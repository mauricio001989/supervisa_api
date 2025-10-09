# frozen_string_literal: true

class ProductSerializer < ActiveModel::Serializer
  attribute :id
  attribute :name
  attribute :price
  attribute :stock
end
