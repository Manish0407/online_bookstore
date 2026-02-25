class BooksController < ApplicationController
  def index
    @page     = safe_page
    @per_page = safe_per_page

    scope = base_scope
    scope = apply_filters(scope)

    @total_books = scope.distinct.count
    @total_pages = (@total_books / @per_page.to_f).ceil

    @books = scope
               .distinct
               .offset((@page - 1) * @per_page)
               .limit(@per_page)

    @categories = Category.all
  end

  def show
    @book = Book
              .with_attached_cover_photo
              .includes(
                :category,
                :authors,
                :tags,
                reviews: :user
              )
              .find(params[:id])
    @reviews = @book.reviews.order(created_at: :desc)
    @review = @book.reviews.build
  end

  private

  def base_scope
    Book
      .includes(:category, :authors, :tags, cover_photo_attachment: :blob)
      .references(:tags)
  end

  def apply_filters(scope)
    scope = scope.where(category_id: params[:category_id]) if params[:category_id].present?

    if params[:tag].present?
      scope = scope.joins(:tags)
                   .where(tags: { name: params[:tag].downcase })
    end

    scope
  end

  def safe_page
    params[:page].to_i > 0 ? params[:page].to_i : 1
  end

  def safe_per_page
    per_page = params[:per_page].to_i
    per_page > 0 ? [per_page, 50].min : 12
  end
end