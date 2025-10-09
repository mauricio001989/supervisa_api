FactoryBot.define do
  factory :order do
    association :user

    transient do
      items_data do
        [
          { product_id: create(:product).id, quantity: rand(5..10) },
          { product_id: create(:product).id, quantity: rand(15..25)  }
        ]
      end
    end

    after(:build) do |order, evaluator|
      evaluator.items_data.each do |item|
        order.order_items.build(product_id: item[:product_id], quantity: item[:quantity])
      end
    end
  end
end
