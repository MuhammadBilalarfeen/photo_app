Rails.application.routes.draw do
  resources :images
  root "welcome#index"

  devise_for :users, controllers: { registrations: 'registrations' }

  get "up" => "rails/health#show", as: :rails_health_check
end