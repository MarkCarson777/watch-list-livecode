Rails.application.routes.draw do
  # Legacy/standalone GET routes (often superseded by resources below).
  get "bookmarks/new"
  get "lists/index"
  get "lists/show"
  get "lists/new"
  # Health check endpoint (e.g. for load balancers); path /up, named route rails_health_check_path.
  get "up" => "rails/health#show", as: :rails_health_check
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  # Home page: lists index.
  root "lists#index"

  # Full CRUD for lists; nested under each list: new and create for bookmarks.
  resources :lists do
    resources :bookmarks, only: [ :new, :create ]
  end

  # Destroy bookmark by ID (no need to be nested under list for DELETE).
  resources :bookmarks, only: [ :destroy ]
end
