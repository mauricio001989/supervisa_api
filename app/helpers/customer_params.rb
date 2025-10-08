# frozen_string_literal: true

class CustomerParams < BasePermittedParams
  REQUIRED_PARAMS = %i[email address name]
  PERMITTED_PARAMS = %i[email address name role password password_confirmation]
end
