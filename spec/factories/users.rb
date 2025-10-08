FactoryBot.define do
  factory :user do
    email                 { Faker::Internet.unique.email(domain: 'supervisa.com') }
    address               { Faker::Address.full_address }
    name                  { Faker::Name.unique.name }

    trait :with_admin_role do
      role                  { 'admin' }
      password              { 'M@o123' }
      password_confirmation { 'M@o123' }
      confirmed_at          { Time.current }
    end
  end
end
