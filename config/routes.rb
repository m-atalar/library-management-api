Rails.application.routes.draw do
  # API routes
  namespace :api do
    namespace :v1 do
      resources :users
      resources :books
      resources :authors
      resources :categories
      resources :loans
    end
  end

  # Health check endpoint
  get "up" => "rails/health#show", as: :rails_health_check
end
