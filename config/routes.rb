Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "races#index"

  resources :participants, only: [ :index, :new, :create ]

  resources :races do
    resources :lane_assignments, only: [ :new, :create, :destroy ], shallow: true
    resources :results, only: [ :new, :create, :edit, :update ], shallow: true
  end
end
