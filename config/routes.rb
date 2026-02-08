Rails.application.routes.draw do
  devise_for :users

  root to: "home#index"

  get "up" => "rails/health#show", as: :rails_health_check
  resources :agendas do
    delete :decline_invite, on: :member
  end
  resources :audit_logs, only: [ :index ]
end
