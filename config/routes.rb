Rails.application.routes.draw do
  root "stats#index"

  get "dashboard", to: "stats#index"
  get "stats/data", to: "stats#data"

  post "stats", to: "stats#create", as: :create_stat
  patch "stats/:id", to: "stats#update", as: :update_stat
  delete "stats/:id", to: "stats#destroy", as: :delete_stat
end