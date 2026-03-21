Rails.application.routes.draw do
  get "users/show"
  get "events/index"
  get "events/show"
  get "events/new"
  get "events/create"
  devise_for :users
  get "home/index"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

# Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
# get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
# get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

# Defines the root path route ("/")
# root "posts#index"

root "events#index"
resources :events, only: [ :index, :show, :new, :create, :edit, :update, :destroy ]

## Users
resources :users, only: [ :show ]

# Attending
resources :events, only: [ :index, :show, :new, :create ] do
  # Nested route for RSVP / attendees
  resource :event_attendance, only: [ :create, :destroy ]
  resource :event_invitation, only: [ :create, :destroy ]
end
end
