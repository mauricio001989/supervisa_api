FactoryBot.define do
  factory :product do
    name  { Faker::Commerce.product_name }
    price { Faker::Commerce.price(range: 1.0..9999.99) }
    stock { Faker::Number.between(from: 1, to: 500) }
  end
end
