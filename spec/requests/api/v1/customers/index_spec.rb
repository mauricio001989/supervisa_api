require 'swagger_helper'

RSpec.describe 'GET #Index', openapi_spec: 'api/v1/customers/swagger.json', type: :request do
  path '/api/v1/customers' do
    before { create_list(:user, 10) }

    get 'Index Customer' do
      tags 'Customers'

      include_context 'with swagger auth header parameters'
      include_context 'with swagger pagination query params'

      response '200', 'ok' do
        include_context 'with swagger pagination response headers and presence validation'
        include_context 'with swagger response example', 'v1/customers/collection'

        it_behaves_like 'with required authentication headers when generating Swagger docs'

        context 'when user is authenticated' do
          include_context 'with authenticated user'

          it_behaves_like 'expect specific HTTP status', :ok
          it_behaves_like 'validate response length', 11
          it_behaves_like 'the JSON schema located in', 'v1/customers/collection'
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
