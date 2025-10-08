require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'validations' do
    subject(:user) { build(:user, :with_admin_role) }

    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_presence_of(:password) }
    it { is_expected.to validate_length_of(:password).is_at_least(6) }

    it { is_expected.to validate_uniqueness_of(:email).scoped_to(:provider).case_insensitive }
  end

  describe 'factory' do
    it 'has a valid factory customer user' do
      expect(build(:user)).to be_valid
    end

    it 'has a valid factory admin user' do
      expect(build(:user, :with_admin_role)).to be_valid
    end
  end
end
