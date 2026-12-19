Rails.application.routes.draw do
  devise_for :users, skip: :all

  devise_scope :user do
    get 'users/sign_up', to: 'users/registrations#new', as: :new_user_registration
    post 'users', to: 'users/registrations#create', as: :user_registration

    get 'users/confirmation/new', to: 'users/confirmations#new', as: :new_user_confirmation
    get 'users/confirmation', to: 'users/confirmations#show', as: :user_confirmation
    post 'users/confirmation', to: 'users/confirmations#create'

    get 'users/confirmation/pending', to: 'users/confirmations#pending', as: :pending_user_confirmation
    post 'users/confirmation/resend', to: 'users/confirmations#resend', as: :resend_user_confirmation
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get 'up' => 'rails/health#show', as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
