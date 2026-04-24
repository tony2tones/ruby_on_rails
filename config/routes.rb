Rails.application.routes.draw do
  namespace :api do
    resources :matches
    resources :events
    resources :players
    resources :todos do
      member do
        patch 'update_completed'
      end
    end
  end

  # get "up" => "rails/health#show", as: :rails_health_check
end
