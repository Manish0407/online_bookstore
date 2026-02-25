class Review < ApplicationRecord
  belongs_to :user
  belongs_to :book

  validates :rating, presence: true,
                     inclusion: { in: 1..5 }

  validates :review, presence: true,
                     length: { minimum: 5 }

  validates :user_id, uniqueness: { scope: :book_id }
  after_commit :broadcast_review, on: :create
  after_commit :enqueue_notification_job, on: :create

  private

  def broadcast_review
    # Book ke liye stream
    Turbo::StreamsChannel.broadcast_append_to(
      book,           # stream target
      target: "reviews", 
      partial: "reviews/review", 
      locals: { review: self }
    )
  end

  def enqueue_notification_job
    ReviewNotificationJob.perform_later(self.id)
  end
end
