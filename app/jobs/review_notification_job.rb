class ReviewNotificationJob < ApplicationJob
  queue_as :default

  def perform(review_id)
    review = Review.includes(book: :authors, user: []).find(review_id)
    book = review.book
    authors = book.authors
    reviewer = review.user

    authors.each do |author|
      AuthorMailer.new_review_notification(author: author, review: review).deliver_later
    end
  end
end
