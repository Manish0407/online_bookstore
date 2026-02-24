require "rails_helper"

RSpec.describe ReviewNotificationJob, type: :job do
  include ActiveJob::TestHelper

  describe "#perform" do
    let!(:user) { create(:user) }
    let!(:book) { create(:book) }
    let!(:author1) { create(:author) }
    let!(:author2) { create(:author) }
    let!(:review) { create(:review, book: book, user: user) }

    before do
      book.authors << [author1, author2]
      clear_enqueued_jobs
    end

    it "enqueues email for each author" do
      expect {
        ReviewNotificationJob.perform_now(review.id)
      }.to have_enqueued_job(ActionMailer::MailDeliveryJob).exactly(2).times
    end

    it "calls AuthorMailer with correct arguments" do
      expect(AuthorMailer).to receive(:new_review_notification)
        .with(author: author1, review: review)
        .and_call_original

      expect(AuthorMailer).to receive(:new_review_notification)
        .with(author: author2, review: review)
        .and_call_original

      ReviewNotificationJob.perform_now(review.id)
    end
  end
end
