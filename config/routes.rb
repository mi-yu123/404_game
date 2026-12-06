Rails.application.routes.draw do
  get "forum_posts/show"
  root "title#index"
  get "directory", to: "directory#index"
  resources :forum_posts, only: [:show]
  get "forum", to: "forum#index"

  get "archive", to: "archive#index"
  get "archive/:id", to: "archive#show", as: "archive_file"

  get "users", to: "users#index"
  get "users/:id", to: "users#show", as: "user"

  get "lost", to: "lost#index"
  get "lost/:id", to: "lost#show", as: "lost_area"
  post "lost/:id/explore", to: "lost#explore", as: "explore_lost_area"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
