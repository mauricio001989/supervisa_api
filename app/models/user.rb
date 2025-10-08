
# frozen_string_literal: true

class User < ApplicationRecord
  include DeviseTokenAuth::Concerns::User

  extend Devise::Models
  devise :database_authenticatable, :registerable, :confirmable, :recoverable, :rememberable, :validatable

  enum :role, { customer: 0, admin: 1 }

  validates :email, uniqueness: { case_sensitive: false, scope: :provider }, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :email, :address, :name, presence: true

  private

  def password_required?
    return false if customer?

    super
  end

  def confirmation_required?
    return false if customer?

    super
  end
end
