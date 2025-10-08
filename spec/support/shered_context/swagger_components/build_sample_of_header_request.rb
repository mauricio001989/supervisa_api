# frozen_string_literal: true

# ======================================================================
# 📌 NOTE: Shared context for Swagger authentication header parameters
# ======================================================================
#
# ℹ️ NOTE: This context defines the authentication headers required by the API.
#          It declares the following parameters:
#            - `access-token`      → JWT or auth token provided after login
#            - `client`            → Client identifier used by token-based authentication
#            - `uid`               → User identifier (usually the email)
#            - `expiry`            → Expiration timestamp for the token
#            - `authorization`     → Alternative auth header (compatibility purposes)
#            - `X-Accept-Language` → It allows clients to request responses in a specific locale [`es`, `en`...].
#
# 💡 EXAMPLE USAGE:
#
#   RSpec.describe 'GET /api/...', type: :request do
#     path '/api/../..' do
#       let(:id) { ... }
#
#       get 'Show...' do
#         tags '...'
#
#         parameter name: :id, in: :path, type: :string
#         include_context 'with swagger auth header parameters' 👈 <== IT IS IMPLEMENTED HERE.
#
#         response '200', 'ok' do
#           include_context 'with authenticated user' 🔥 <== THIS IS REQUIRED.
#
#           ...
#         end
#       end
#     end
#   end
#
# ⚠️ IMPORTANT: These headers must be populated by a prior login/authentication step.
#
shared_context 'with swagger auth header parameters' do
  parameter name: 'access-token',  in: :header, type: :string, required: true
  parameter name: 'client',        in: :header, type: :string, required: true
  parameter name: 'uid',           in: :header, type: :string, required: true
  parameter name: 'expiry',        in: :header, type: :string, required: true
  parameter name: 'authorization', in: :header, type: :string, required: true

  include_context 'with internationalizacion header'
end

shared_context 'with internationalizacion header' do
  let(:'X-Accept-Language') { 'es' }

  parameter name: 'X-Accept-Language',
  in: :header,
  schema: { type: :string,
    enum: %i[en es],
    default: 'es'
  }
end
