FactoryBot.define do
  factory :book do
    sequence(:title) { |n| "Book Title #{n}" }
    description { "Sample description" }
    price { 100.0 }
    association :category

    trait :with_associations do
      after(:create) do |book|
        authors = create_list(:author, 2)
        tags    = create_list(:tag, 2)

        book.authors = authors
        book.tags    = tags

        create_list(:review, 2, book: book)
      end
    end
  end
end
