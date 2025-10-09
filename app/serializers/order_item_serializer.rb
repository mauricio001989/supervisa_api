# frozen_string_literal: true

class OrderItemSerializer < ActiveModel::Serializer
  attribute :quantity
  attribute :produc_name
  attribute :unit_price
  attribute :subtotal

  def produc_name
    object.product.name
  end

  def unit_price
    object.product.price
  end

  def subtotal
    object.quantity * object.product.price
  end
end
