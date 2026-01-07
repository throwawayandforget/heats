Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "races#index"

  resources :participants, only: [ :index, :new, :create ]

  resources :races do
    resources :results, only: [ :new, :create, :edit, :update ], shallow: true
  end
end
