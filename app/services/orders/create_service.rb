# frozen_string_literal: true

module Orders
  class CreateService
    def initialize(new_order:, items:)
      @order = new_order
      @items = items
    end

    def execute!
      ActiveRecord::Base.transaction do
        @order.save!
        create_item_order
      end
    end

    private

    def create_item_order
      @items.each do |item|
        product = Product.find_by(id: item[:product_id])

        next if product.blank? || product.stock.zero? || item[:quantity] < 1

        quantity = [ product.stock, item[:quantity] ].min

        @order.order_items.create!(product:, quantity:)
        product.update!(stock: product.stock - quantity)
      end

      raise ActiveRecord::Rollback, "No valid items" if @order.order_items.count.zero?
    end
  end
end
