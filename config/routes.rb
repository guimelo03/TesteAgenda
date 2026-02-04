Rails.application.routes.draw do
  get "agendas/index"
  get "agendas/show"
  get "agendas/new"
  get "agendas/create"
  get "agendas/edit"
  get "agendas/update"
  get "agendas/destroy"
  devise_for :users
  get "up" => "rails/health#show", as: :rails_health_check

  resources :agendas
end
