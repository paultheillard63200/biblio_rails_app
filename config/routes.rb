Rails.application.routes.draw do
  root "home#index"

  resources :people do
    member do
      patch :return_all_books
      post :borrow_book
    end
  end

  resources :books do
    member do
      patch :return_book
    end
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
end
