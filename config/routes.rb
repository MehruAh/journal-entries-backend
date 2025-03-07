Rails.application.routes.draw do
  resources :journal_entries, only: [:index]
  get "up" => "rails/health#show", as: :rails_health_check

end
