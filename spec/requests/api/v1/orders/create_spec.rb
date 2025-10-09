require 'swagger_helper'

RSpec.describe 'POST #Create', openapi_spec: 'api/v1/orders/swagger.json', type: :request do
  path '/api/v1/orders' do
    let(:payload) { build(:order_payload) }

    post 'Create order' do
      tags 'Orders'

      include_context 'with swagger auth header parameters'
      include_context 'with swagger request example', 'v1/orders/request_create'

      response '200', 'ok' do
        include_context 'with swagger response example', 'v1/orders/response'

        it_behaves_like 'with required authentication headers when generating Swagger docs'

        context 'when user is authenticated' do
          include_context 'with authenticated user'

          it_behaves_like 'expect specific HTTP status', :ok
          it_behaves_like 'increase records created', Order, 1
          it_behaves_like 'the JSON schema located in', 'v1/orders/response'
        end
      end

      response '401', 'unauthorized' do
        include_context 'with swagger response example', 'v1/error'

        context 'when user is not authenticated' do
          include_context 'with unauthenticated request'

          it_behaves_like 'expect specific HTTP status', :unauthorized
          it_behaves_like 'increase records created', Order, 0
          it_behaves_like 'the JSON schema located in', 'v1/error'
        end
      end
    end
  end
end
