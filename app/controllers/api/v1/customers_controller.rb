# frozen_string_literal: true

module Api
  module V1
    class CustomersController < ApiController
      def index
        render json: pagination(scope: User.all)
      end

      def create
        user = User.create!(customer_params)

        render json: user
      end

      private

      def customer_params
        CustomerParams.permit(params:)
      end
    end
  end
end
