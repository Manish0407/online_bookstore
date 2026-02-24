require "rails_helper"

RSpec.describe "Reviews", type: :request do
  include Devise::Test::IntegrationHelpers
  include ActiveJob::TestHelper

  let!(:book) { create(:book) }
  let(:html_headers) { { "ACCEPT" => "text/html" } }

  describe "POST /books/:book_id/reviews" do
    context "when user is not logged in" do
      it "returns unauthorized status" do
        post book_reviews_path(book),
             params: {
               review: { rating: 5, review: "Great book" }
             },
             headers: html_headers

        expect(response).to have_http_status(:unauthorized)
      end
    end

    context "when user is logged in" do
      let(:user) { create(:user) }

      before do
        sign_in user
      end

      it "creates a review" do
        expect {
          post book_reviews_path(book),
               params: {
                 review: { rating: 5, review: "Great book" }
               },
               headers: html_headers
        }.to change(Review, :count).by(1)
      end

      it "assigns current_user to review" do
        post book_reviews_path(book),
             params: {
               review: { rating: 5, review: "Very nice book" }
             },
             headers: html_headers

        review = Review.last
        expect(review).not_to be_nil
        expect(review.user).to eq(user)
      end

      it "enqueues ReviewNotificationJob" do
        expect {
          post book_reviews_path(book),
               params: {
                 review: { rating: 5, review: "Awesome" }
               },
               headers: html_headers
        }.to have_enqueued_job(ReviewNotificationJob)
      end

      it "redirects to book on success" do
        post book_reviews_path(book),
             params: {
               review: { rating: 5, review: "Nice book" }
             },
             headers: html_headers

        expect(response).to redirect_to(book)
      end

      it "returns unprocessable_entity when invalid" do
        post book_reviews_path(book),
             params: {
               review: { rating: nil, review: "" }
             },
             headers: html_headers

        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end
end
