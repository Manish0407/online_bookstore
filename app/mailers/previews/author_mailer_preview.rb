class AuthorMailerPreview < ActionMailer::Preview
  def new_review_notification
    review = Review.first || Review.new(rating: 5, review: "Great book!", user: User.first, book: Book.first)
    author = review.book.authors.first
    AuthorMailer.new_review_notification(author: author, review: review)
  end
end
