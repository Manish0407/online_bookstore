# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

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

BookUpsertService.new(books_data).call