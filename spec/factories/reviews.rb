FactoryBot.define do
  factory :review do
    rating { 5 }
    review { "Great book!" }
    association :book
    association :user
  end
end