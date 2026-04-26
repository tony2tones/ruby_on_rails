Rails.application.routes.draw do
  namespace :api do
    resources :matches do
      get "events", on: :member
    end
    resources :events
    resources :players
    resources :todos do
      member do
        patch "update_completed"
      end
    end
  end
end
