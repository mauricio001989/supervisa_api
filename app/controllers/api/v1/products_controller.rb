# frozen_string_literal: true

module Api
  module V1
    class ProductsController < ApiController
      def index
        render json: pagination(scope: Product.all)
      end

      def create
        product = Product.create!(product_params)

        render json: product
      end

      private

      def product_params
        ProductParams.permit(params:)
      end
    end
  end
end
