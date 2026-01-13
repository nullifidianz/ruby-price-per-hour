Rails.application.routes.draw do
  devise_for :users, controllers: { registrations: "users/registrations" }

  authenticated :user do
    root to: "items#index", as: :authenticated_root
  end

  unauthenticated do
    root to: "home#index"
  end

  resource :user, only: [ :edit, :update ], controller: "users"
  resources :items, only: [ :index, :new, :create ]
end
