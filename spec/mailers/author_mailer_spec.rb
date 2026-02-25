require "rails_helper"

RSpec.describe AuthorMailer, type: :mailer do
  describe "#new_review_notification" do
    let(:author)   { create(:author, email: "author@test.com", name: "John") }
    let(:book)     { create(:book) }
    let(:user)     { create(:user, email: "user@test.com") }
    let(:review)   { create(:review, book: book, user: user, rating: 5, review: "Amazing book!") }

    let(:mail) do
      described_class.new_review_notification(author: author, review: review)
    end

    it "renders the subject" do
      expect(mail.subject).to eq("New Review for Your Book: #{book.title}")
    end

    it "sends to the correct author" do
      expect(mail.to).to eq([author.email])
    end

    it "uses the default from address" do
      expect(mail.from).to eq(["no-reply@bookstore.com"])
    end

    it "assigns instance variables" do
      expect(mail.body.encoded).to include(book.title)
      expect(mail.body.encoded).to include(user.email)
      expect(mail.body.encoded).to include("Amazing book!")
    end
  end
end
