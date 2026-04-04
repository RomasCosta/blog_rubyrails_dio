Rails.application.routes.draw do

  get "/livros", to: "livros#index"

  get "/livros/new", to: "livros#new"
  post "/livros", to: "livros#create"

  get "/livros/:id", to: "livros#show"

  get "/livros/:id/edit", to: "livros#edit"
  patch "/livros/:id", to: "livros#update"
  put "/livros/:id", to: "livros#update"

  delete "/livros/:id", to: "livros#destroy"

  get "/blog/:title", to: "blog#show"

  root "livros#index"
  resources :livros

end
