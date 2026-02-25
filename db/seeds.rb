# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

3.times do |i|
  user = User.find_or_initialize_by(email: "user#{i+1}@example.com")

  unless user.persisted?
    user.password = "password123"
    user.password_confirmation = "password123"
    user.save!
  end
end

books_data = [
  {
    title: "Atomic Habits",
    description: "Life changing habits book",
    price: 491.0,
    category: "Self Help",
    authors: ["James Clear"],
    tags: ["Productivity", "Habits"],
    cover_photo_path: Rails.root.join("lib/assets/images/atomic_habits.jpg")
  },
  {
    title: "Seven Endless Forests",
    description: "A thrilling fantasy adventure",
    price: 499.0,
    category: "Fantasy",
    authors: ["James Clear"],
    tags: ["Adventure", "Fantasy"],
    cover_photo_path: Rails.root.join("lib/assets/images/book-cover-1.jpg")
  },
  {
    title: "The Gambler",
    description: "A thrilling story about gambling and life",
    price: 1947.0,
    category: "Fiction",
    authors: ["Fyodor Dostoevsky"],
    tags: ["Adventure", "Drama"],
    cover_photo_path: Rails.root.join("lib/assets/images/gambler.jpg")
  },
  {
    title: "The Talisman",
    description: "A gripping fantasy novel about a quest for a magical talisman",
    price: 599.0,
    category: "Fantasy",
    authors: ["Stephen King", "Peter Straub"],
    tags: ["Fantasy", "Sci-Fi"],
    cover_photo_path: Rails.root.join("lib/assets/images/talisman.jpeg")
  },
]

20.times do |i|
  books_data << {
    title: "Sample Book #{i + 1}",
    description: "This is a demo description for sample book #{i + 1}.",
    price: rand(200..1500),
    category: ["Fantasy", "Fiction", "Self Help", "Science", "Biography"].sample,
    authors: [
      ["Author A"],
      ["Author B"],
      ["Author C"],
      ["Author A", "Author B"]
    ].sample,
    tags: [
      ["Adventure", "Fantasy"],
      ["Drama", "Life"],
      ["Productivity", "Mindset"],
      ["Science", "Research"],
      ["Inspiration", "Growth"]
    ].sample,
    cover_photo_path: Rails.root.join("lib/assets/images/book-cover-1.jpg")
  }
end

BookUpsertService.new(books_data).call

# Create some reviews for testing
users = User.all

Book.find_each do |book|
  rand(2..5).times do
    Review.find_or_create_by!(
      book: book,
      user: users.sample
    ) do |review|
      review.rating = rand(1..5)
      review.review = "This is a sample review text."
    end
  end
end