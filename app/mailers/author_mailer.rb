class AuthorMailer < ApplicationMailer
  default from: "no-reply@bookstore.com"

  # Notify a single author about a new review
  def new_review_notification(author:, review:)
    @author = author
    @review = review
    @book = review.book
    @reviewer = review.user

    mail(
      to: author.email,
      subject: "New Review for Your Book: #{@book.title}"
    )
  end
end
