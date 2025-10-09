# frozen_string_literal: true

puts "create user admin"
FactoryBot.create(:user, :with_admin_role, email: 'admin@supervisa.com')

puts 'create customer user'
FactoryBot.create_list(:user, 30)

puts 'create product list'
FactoryBot.create_list(:product, 25)
