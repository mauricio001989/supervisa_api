require 'swagger_helper'

RSpec.describe 'GET #Show', openapi_spec: 'api/v1/orders/swagger.json', type: :request do
  path '/api/v1/orders/{id}' do
    let(:orders) { create_list(:order, 3) }
    let(:id) { orders.last.id }

    get 'Show order' do
      tags 'Orders'

      parameter name: :id, in: :path, type: :string
      include_context 'with swagger auth header parameters'

      response '200', 'ok' do
        include_context 'with swagger response example', 'v1/orders/response'

        it_behaves_like 'with required authentication headers when generating Swagger docs'

        context 'when user is authenticated' do
          include_context 'with authenticated user'

          it_behaves_like 'expect specific HTTP status', :ok
          it_behaves_like 'validate response attribute', 'id', -> { id }
          it_behaves_like 'the JSON schema located in', 'v1/orders/response'
        end
      end

      response '404', 'not_found' do
        include_context 'with swagger response example', 'v1/error'

        let(:id) { -1 }

        context 'when user does not exist' do
          include_context 'with authenticated user'

          it_behaves_like 'expect specific HTTP status', :not_found
          it_behaves_like 'the JSON schema located in', 'v1/error'
        end
      end

      response '401', 'unauthorized' do
        include_context 'with swagger response example', 'v1/error'

        context 'when user is not authenticated' do
          include_context 'with unauthenticated request'

          it_behaves_like 'expect specific HTTP status', :unauthorized
          it_behaves_like 'the JSON schema located in', 'v1/error'
        end
      end
    end
  end
end
