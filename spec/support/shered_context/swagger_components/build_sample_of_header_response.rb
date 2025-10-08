# frozen_string_literal: true

# ======================================================================
# 📌 NOTE: Shared Context: For swagger authentication response headers and presence validation
# ======================================================================
#
# Defines the authentication headers returned by the API once a user is logged in.
#
# ℹ️ NOTE: This context defines the authentication headers response by the API.
#          It declares the following parameters:
#            - `access-token`      → JWT or auth token provided after login
#            - `client`            → Client identifier used by token-based authentication
#            - `uid`               → User identifier (usually the email)
#            - `expiry`            → Expiration timestamp for the token
#            - `authorization`     → Alternative auth header (compatibility purposes)
#
# 💡 EXAMPLE USAGE:
#
#   RSpec.describe 'GET /api/../..', type: :request do
#     path '/api/../..' do
#       get 'Index...' do
#         tags '...'
#
#         include_context 'with swagger auth header parameters' 🔥 <== THIS IS REQUIRED.
#         include_context 'with swagger pagination query params' 🔥 <== THIS IS REQUIRED.
#
#         response '200', 'ok' do
#           include_context 'with required authentication headers when generating Swagger docs' 👈 <== IT IS IMPLEMENTED HERE.
#           include_context 'with swagger pagination response headers and presence validation' 👈 <== IT IS IMPLEMENTED HERE.
#
#           context 'when user is authenticated' do
#              include_context 'with authenticated user' 🔥 <== THIS IS REQUIRED.
#           end
#         end
#       end
#     end
#   end
#
# ⚠️ IMPORTANT: Use this context in any endpoint that requires authentication.
#
shared_context 'with required authentication headers when generating Swagger docs' do
    header 'access-token',  type: :string, description: 'Authentication access token'
    header 'client',        type: :string, description: 'Client identifier'
    header 'uid',           type: :string, description: 'User unique identifier'
    header 'expiry',        type: :string, description: 'Token expiry timestamp'
    header 'authorization', type: :string, description: 'Authorization bearer token'
  end

# ======================================================================
# 📌 NOTE: Shared Context: with swagger pagination response headers
# ======================================================================
#
# ℹ️ NOTE: This context defines the page headers response by the API.
#          It declares the following parameters:
#           - Current-Page : The number of the page currently returned in the response.
#           - Page-Limit   : The maximum number of items that can be included in a single page.
#           - Total-Count  : The total number of records available for the request.
#           - Total-Pages  : The total number of pages available based on the current Page-Limit.
#
# ⚠️ IMPORTANT: This context is only necessary in `Index` response.
#
shared_context 'with swagger pagination response headers and presence validation' do
  header 'Current-Page', type: :integer, description: 'Index of the current page'
  header 'Page-Limit',   type: :integer, description: 'Maximum number of items per page'
  header 'Total-Count',  type: :integer, description: 'Total number of records'
  header 'Total-Pages',  type: :integer, description: 'Total number of available pages'
end
