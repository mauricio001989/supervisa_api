require 'swagger_helper'

RSpec.describe 'POST #Create', openapi_spec: 'auth/swagger.json', type: :request do
  path '/auth/sign_in' do
    let(:auth_user) { create(:user, :with_admin_role) }
    let(:payload) { { email: auth_user.email, password: auth_user.password } }

    post 'User sign in' do
      tags 'User login'

      consumes 'application/json'
      parameter name: :payload, in: :body, schema: load_json_symbolized('spec/schemas/auth/request_user_sign_in.json')

      response '200', 'ok' do
        include_context 'with swagger response example', 'v1/users/user'

        it_behaves_like 'with required authentication headers when generating Swagger docs'
        it_behaves_like 'expect specific HTTP status', :ok
        it_behaves_like 'the JSON schema located in', 'v1/users/user'
      end
    end
  end
end
