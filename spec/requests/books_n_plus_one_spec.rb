require "rails_helper"

RSpec.describe "Books N+1 prevention", type: :request do
  describe "GET /books" do
    it "query count stays stable even with more books" do
      create_list(:book, 5, :with_associations)

      first_count = count_queries do
        get books_path
      end

      create_list(:book, 20, :with_associations)

      second_count = count_queries do
        get books_path
      end

      expect(second_count).to be <= first_count + 2
    end
  end

  describe "GET /books/:id" do
    it "does not trigger excessive queries on show page" do
      book = create(:book, :with_associations)

      query_count = count_queries do
        get book_path(book)
      end

      expect(query_count).to be <= 12
    end
  end
end