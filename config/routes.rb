Rails.application.routes.draw do
  # API routes
  namespace :api do
    namespace :v1 do
      # Hello endpoint
      get 'hello', to: 'hello#index'
      
      # Resources
      resources :users
      resources :articles
      resources :comments
      resources :categories
      resources :tags
    end
  end
  
  # Health check endpoint
  get "up" => "rails/health#show", as: :rails_health_check
end

