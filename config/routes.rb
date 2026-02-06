Rails.application.routes.draw do
  root "products#index"

  resources :products, only: [ :index, :show ]

  get "/checkout", to: "payments#checkout"
end
