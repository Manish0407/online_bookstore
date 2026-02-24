require "rails_helper"

RSpec.describe BookUpsertService, type: :service do
  describe "#call" do
    let(:books_data) do
      [
        {
          title: "Clean Code",
          description: "A book about writing cleaner code",
          price: 499,
          category: "Programming",
          authors: ["Robert Martin"],
          tags: ["Coding", " Best Practices "],
          cover_photo_path: nil
        }
      ]
    end

    subject(:service) { described_class.new(books_data) }

    it "creates a new book with associations" do
      expect {
        service.call
      }.to change(Book, :count).by(1)
       .and change(Category, :count).by(1)
       .and change(Author, :count).by(1)
       .and change(Tag, :count).by(2)

      book = Book.last

      expect(book.category.name).to eq("Programming")
      expect(book.authors.first.name).to eq("Robert Martin")
      expect(book.tags.map(&:name)).to contain_exactly("coding", "best practices")
    end

    it "updates existing book instead of creating duplicate" do
      existing_book = create(:book, title: "Clean Code")

      expect {
        service.call
      }.not_to change(Book, :count)

      expect(existing_book.reload.description).to eq("A book about writing cleaner code")
      expect(existing_book.price).to eq(499)
    end

    it "attaches cover photo if path exists" do
      file = Tempfile.new(["cover", ".jpg"])
      file.write("dummy data")
      file.rewind

      books_data.first[:cover_photo_path] = file.path

      service.call

      book = Book.last
      expect(book.cover_photo).to be_attached

      file.close
      file.unlink
    end

    it "rolls back transaction if any book fails" do
      allow_any_instance_of(Book).to receive(:save!).and_raise(ActiveRecord::RecordInvalid)

      expect {
        service.call rescue nil
      }.not_to change(Book, :count)
    end
  end
end
