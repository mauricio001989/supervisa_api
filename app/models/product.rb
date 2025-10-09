# frozen_string_literal: true

class Product < ApplicationRecord
  validates :name, :price, :stock, presence: true
end
