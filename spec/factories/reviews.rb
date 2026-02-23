FactoryBot.define do
  factory :review do
    user { nil }
    book { nil }
    rating { 1 }
    review { "MyText" }
  end
end
