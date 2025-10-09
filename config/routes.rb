# frozen_string_literal: true

Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'

  mount_devise_token_auth_for 'User', at: 'auth', skip: [ :registrations ], controllers: {
    sessions: 'auth/sessions'
  }

  namespace :api do
    namespace :v1, defaults: { format: :json } do
      resources :customers, only: %i[index create]
      resources :products, only: %i[index create]
      resources :orders, only: %i[index create show]
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
