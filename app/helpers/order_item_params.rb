# frozen_string_literal: true

class OrderItemParams < BasePermittedParams
  PERMITTED_PARAMS = %i[product_id quantity]
end
