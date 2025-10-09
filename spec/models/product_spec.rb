require 'rails_helper'

RSpec.describe Product, type: :model do
  describe 'validations' do
    subject(:product) { build(:product) }

    it { is_expected.to validate_length_of(:name) }
    it { is_expected.to validate_length_of(:price) }
    it { is_expected.to validate_length_of(:stock) }
  end

  describe 'factory' do
    it 'has a valid factory' do
      expect(build(:product)).to be_valid
    end
  end
end
