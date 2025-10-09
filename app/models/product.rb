# frozen_string_literal: true

class Product < ApplicationRecord
  validates :name, :price, :stock, presence: true

  has_many :order_items, dependent: :destroy
end
