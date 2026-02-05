Rails.application.routes.draw do
  devise_for :users

  authenticated :user do
    root to: "agendas#index", as: :authenticated_root
  end

  unauthenticated do
    root to: "devise/sessions#new", as: :unauthenticated_root
  end

  resources :audit_logs, only: [ :index ]

  get "up" => "rails/health#show", as: :rails_health_check

  resources :agendas
end
