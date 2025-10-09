# frozen_string_literal: true

class OrderSerializer < ActiveModel::Serializer
  attribute :id
  attribute :total

  has_one :user
  has_many :order_items
end
