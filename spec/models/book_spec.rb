require "rails_helper"

RSpec.describe Book, type: :model do
  describe "associations" do
    it { is_expected.to belong_to(:category) }

    it do
      is_expected.to have_and_belong_to_many(:authors)
        .join_table(:book_authors)
    end

    it do
      is_expected.to have_and_belong_to_many(:tags)
        .join_table(:book_tags)
    end

    it { is_expected.to have_many(:reviews).dependent(:destroy) }
  end

  describe "Active Storage" do
    it "can have one attached cover photo" do
      book = create(:book)
      expect(book.cover_photo).to be_an_instance_of(ActiveStorage::Attached::One)
    end
  end

  describe "validations" do
    subject { build(:book) }

    it { is_expected.to validate_presence_of(:title) }
    it { is_expected.to validate_presence_of(:price) }

    it do
      is_expected.to validate_numericality_of(:price)
        .is_greater_than_or_equal_to(0)
    end
  end

  describe "#average_rating" do
    let(:book) { create(:book) }

    it "returns nil when there are no reviews" do
      expect(book.average_rating).to be_nil
    end

    it "returns average rating rounded to 2 decimals" do
      create(:review, book: book, rating: 4)
      create(:review, book: book, rating: 5)

      expect(book.average_rating).to eq(4.5)
    end

    it "rounds to 2 decimal places" do
      create(:review, book: book, rating: 4)
      create(:review, book: book, rating: 3)
      create(:review, book: book, rating: 5)

      expect(book.average_rating).to eq(4.0)
    end
  end

  describe "dependent destroy" do
    it "destroys associated reviews when book is destroyed" do
      book = create(:book)
      create(:review, book: book)

      expect { book.destroy }.to change(Review, :count).by(-1)
    end
  end
end