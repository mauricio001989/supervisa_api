# frozen_string_literal: true

class OrderParams < BasePermittedParams
  REQUIRED_PARAMS = %i[user_id items]
  PERMITTED_PARAMS = [
    :user_id,
    items: [ OrderItemParams::PERMITTED_PARAMS ]
  ]
end
