# frozen_string_literal: true

module ErrorHandler
  extend ActiveSupport::Concern

  ERROR_MAP = {
    ActiveRecord::RecordNotFound => :not_found,
    ActiveRecord::RecordInvalid => :unprocessable_content,
    ActionController::ParameterMissing => :bad_request,
    Pagy::OverflowError => :pagination_errors,
    Pagy::VariableError => :pagination_errors
  }.freeze

  included do
    ERROR_MAP.each do |error_class, status|
      rescue_from error_class do |exception|
        render_error(exception.message, status)
      end
    end
  end

  private

  def render_error(message, status)
    render json: { errors: Array(message) }, status:
  end
end
