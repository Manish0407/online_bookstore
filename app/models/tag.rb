class Tag < ApplicationRecord
  has_and_belongs_to_many :books, join_table: :book_tags

  before_validation :normalize_name

  validates :name, presence: true, uniqueness: true

  private

  def normalize_name
    self.name = name.to_s.strip.downcase
  end
end
