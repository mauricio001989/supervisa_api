# frozen_string_literal: true

class Order < ApplicationRecord
  before_commit :calculate_total

  belongs_to :user

  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items

  private

  def calculate_total
    self.total = order_items.sum { |item| item.quantity * item.product.price }
  end
end
