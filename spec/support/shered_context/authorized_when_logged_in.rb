shared_context 'with headers' do # rubocop:disable RSpec/MultipleMemoizedHelpers
  let(:'access-token')  { headers['access-token'] || 'access-token' }
  let(:client)          { headers['client'] || 'client' }
  let(:uid)             { headers['uid'] || 'uid' }
  let(:expiry)          { headers['expiry'] || 'expiry' }
  let(:authorization)   { headers['authorization'] || 'authorization' }
end

shared_context 'with authenticated user' do
  let(:current_user) { create(:user, :with_admin_role) }

  let(:headers) { current_user.create_new_auth_token }

  include_context 'with headers'
end

shared_context 'with unauthenticated request' do
  let(:current_user) { create(:user) }
  let(:headers) { {} }

  include_context 'with headers'
end
