require "rails_helper"

RSpec.describe "ReviewAuthMiddleware", type: :request do
  let!(:book) { create(:book) }

  describe "POST /books/:book_id/reviews" do
    context "when user is not authenticated" do
      it "returns 401 unauthorized" do
        post book_reviews_path(book), params: {
          review: { rating: 5, review: "Great book!" }
        }

        expect(response).to have_http_status(:unauthorized)
        expect(JSON.parse(response.body)["error"]).to eq("Unauthorized")
      end
    end

    context "when user is authenticated" do
      let!(:user) { create(:user) }

      before do
        sign_in user
      end

      it "allows the request" do
        post book_reviews_path(book), params: {
          review: { rating: 5, review: "Amazing book!" }
        }

        expect(response).not_to have_http_status(:unauthorized)
      end
    end
  end
end
