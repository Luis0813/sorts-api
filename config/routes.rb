Rails.application.routes.draw do
devise_for :users,
  defaults: { format: :json },
  controllers: {
    sessions: "users/sessions",
    registrations: "users/registrations"
  }

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  resources :products, only: [ :index, :show, :create ]
  resources :categories, only: [ :index, :create ]
  resources :sections, only: [ :index, :create ]
  resources :bags, only: [ :index, :create ]
  resources :bags_items, only: [ :create, :update ]
  resources :orders, only: [ :index, :create ]
  resources :images, only: [ :create, :destroy ]

  get "user/verify", to: "users#verify"


    # Defines the root path route ("/")
    get "products/:id/sizes", to: "products#sizes_by_color"

  # root "posts#index"
end
