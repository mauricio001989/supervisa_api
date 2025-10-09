require 'rails_helper'

RSpec.describe Order, type: :model do
  let(:order) { create(:order) }

  describe 'Validations' do
    subject { order }

    it { is_expected.to belong_to(:user) }

    it { is_expected.to have_many(:products) }
    it { is_expected.to have_many(:order_items) }
  end

  describe 'factory' do
    it 'has a valid factory' do
      expect(build(:order)).to be_valid
    end
  end
end
