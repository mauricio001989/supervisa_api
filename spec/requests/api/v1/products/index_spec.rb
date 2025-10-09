require 'swagger_helper'

RSpec.describe 'GET #Index', openapi_spec: 'api/v1/products/swagger.json', type: :request do
  path '/api/v1/products' do
    before { create_list(:product, 10) }

    get 'Index Product' do
      tags 'Products'

      include_context 'with swagger auth header parameters'
      include_context 'with swagger pagination query params'

      response '200', 'ok' do
        include_context 'with swagger pagination response headers and presence validation'
        include_context 'with swagger response example', 'v1/products/collection'

        it_behaves_like 'with required authentication headers when generating Swagger docs'

        context 'when user is authenticated' do
          include_context 'with authenticated user'

          it_behaves_like 'expect specific HTTP status', :ok
          it_behaves_like 'validate response length', 10
          it_behaves_like 'the JSON schema located in', 'v1/products/collection'
        end
      end

      response '401', 'unauthorized' do
        include_context 'with swagger response example', 'v1/error'

        context 'when user is not authenticated' do
          include_context 'with unauthenticated request'

          it_behaves_like 'expect specific HTTP status', :unauthorized
        end
      end
    end
  end
end
