# spec/models/review_spec.rb
require "rails_helper"

RSpec.describe Review, type: :model do
  describe "associations" do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to belong_to(:book) }
  end

  describe "validations" do
    subject { build(:review) } # ensure uniqueness validation works properly

    it { is_expected.to validate_presence_of(:rating) }
    it { is_expected.to validate_inclusion_of(:rating).in_range(1..5) }

    it { is_expected.to validate_presence_of(:review) }
    it { is_expected.to validate_length_of(:review).is_at_least(5) }

    it do
      create(:review) # needed for uniqueness validation to work
      is_expected.to validate_uniqueness_of(:user_id)
        .scoped_to(:book_id)
    end
  end

  describe "after_commit callbacks" do
    let(:review) { build(:review) }

    it "enqueues ReviewNotificationJob on create" do
      ActiveJob::Base.queue_adapter = :test
      expect {
        review.save!
      }.to have_enqueued_job(ReviewNotificationJob).with(review.id)
    end

    it "does not enqueue job on update" do
      review.save!
      expect {
        review.update!(review: "Updated review text")
      }.not_to have_enqueued_job(ReviewNotificationJob)
    end
  end
end
