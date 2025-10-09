# frozen_string_literal: true

class ProductParams < BasePermittedParams
  PERMITTED_PARAMS = %i[ name price stock ]
  REQUIRED_PARAMS = %i[ name price stock ]
end
