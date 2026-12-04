Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  get 'orders/new'
  get 'orders/create'
  get 'orders/show'
  devise_for :users
  get 'categories/index'
  get 'categories/show'
  get 'categories/edit'
  get 'reviews/index'
  get 'reviews/show'
  get 'reviews/edit'
  get 'dashboard/index'
  get 'products/index'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  root "dashboards#index"

  resources :products
  resources :reviews
  resources :categories
  resources :favorites, only: [:index, :create, :destroy]
  resources :cart_items, only: [:create,:update ,:destroy]
  resource :cart, only: [:show]
  resources :orders, only: [:new, :create, :show, :index]
end
