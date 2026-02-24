class Author < ApplicationRecord
  has_and_belongs_to_many :books, join_table: :book_authors

  validates :name, presence: true
end
