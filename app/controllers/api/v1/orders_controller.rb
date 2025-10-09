# frozen_string_literal: true

module Api
  module V1
    class OrdersController < ApiController
      def index
        render json: pagination(scope: Order.includes([ :user, order_items: :product ]))
      end

      def create
        Orders::CreateService.new(new_order:, items: order_params[:items]).execute!

        render json: new_order
      end

      def show
        render json: order
      end

      private

      def order_params
        @order_params ||= OrderParams.permit(params:)
      end

      def new_order
        @new_order ||= Order.new(user_id: order_params[:user_id])
      end

      def order
        Order.includes(order_items: :product).find(params[:id])
      end
    end
  end
end
