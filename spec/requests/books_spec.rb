require "rails_helper"

RSpec.describe "Books", type: :request do
  describe "GET /index" do
    let!(:category1) { create(:category) }
    let!(:category2) { create(:category) }

    let!(:book1) { create(:book, category: category1) }
    let!(:book2) { create(:book, category: category2) }

    it "returns http success" do
      get books_path
      expect(response).to have_http_status(:success)
    end

    it "filters by category" do
      get books_path, params: { category_id: category1.id }

      expect(response.body).to include(book1.title)
      expect(response.body).not_to include(book2.title)
    end

    it "paginates results" do
      create_list(:book, 15)

      get books_path, params: { per_page: 5 }

      expect(assigns(:books).size).to eq(5)
    end

    it "limits per_page to maximum 50" do
      create_list(:book, 60)

      get books_path, params: { per_page: 100 }

      expect(assigns(:books).size).to eq(50)
    end
  end

  describe "GET /show" do
    it "returns http success" do
      book = create(:book)

      get book_path(book)

      expect(response).to have_http_status(:success)
    end

    it "returns 404 for non-existent book" do
      get book_path(999_999)

      expect(response).to have_http_status(:not_found)
    end
  end
end
