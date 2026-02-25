class ReviewsController < ApplicationController
  before_action :authenticate_user!

  def create
    @book = Book.find(params[:book_id])
    @review = @book.reviews.build(review_params)
    @review.user = current_user

    if @review.save
      respond_to do |format|
        # format.turbo_stream
        format.html { redirect_to @book, notice: "Review added." }
      end
    else
      @reviews = @book.reviews.order(created_at: :desc)
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "review_form",
            partial: "reviews/form",
            locals: { book: @book, review: @review }
          )
        end
        format.html { render "books/show", status: :unprocessable_entity }
      end
    end
  end

  private

  def review_params
    params.require(:review).permit(:rating, :review)
  end
end
