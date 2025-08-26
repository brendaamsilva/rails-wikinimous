Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"

  # List all
  get "articles", to: "articles#index"

  # Create one
  get "articles/new", to: "articles#new", as: :new_article
  post "articles", to: "articles#create"

  # Show one
  get "articles/:id", to: "articles#show", as: :article

  # Edit one
  get "articles/:id/edit", to: "articles#edit", as: :edit_article
  patch "articles/:id", to: "articles#update"

  # # Delete one
  delete "articles/:id", to: "articles#destroy"


end
