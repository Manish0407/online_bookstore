class Book < ApplicationRecord
  belongs_to :category

  has_and_belongs_to_many :authors, join_table: :book_authors
  has_and_belongs_to_many :tags, join_table: :book_tags

  has_many :reviews, dependent: :destroy

  has_one_attached :cover_photo

  validates :title, presence: true
  validates :price, presence: true,
                    numericality: { greater_than_or_equal_to: 0 }
  

  def average_rating
    reviews.average(:rating)&.round(2)
  end
end
