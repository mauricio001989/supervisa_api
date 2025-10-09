FactoryBot.define do
  factory :order_payload, class: 'Hash' do
    skip_create

    items do
      [
        { product_id: create(:product).id, quantity: rand(1..5) },
        { product_id: create(:product).id, quantity: rand(1..5) }
      ]
    end

    initialize_with do
      {
        user_id: create(:user).id,
        items:
      }.stringify_keys
    end
  end
end
