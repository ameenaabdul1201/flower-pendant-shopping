Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"
  get 'items' , to: 'pages#items' , as: 'items'
  get 'items/:id', to: 'pages#show', as: 'item'
  get 'birthmonth' , to: 'pages#birthmonth', as: 'birthmonth'
  get 'mycart', to: 'pages#cart', as: 'cart'
  get 'donate', to: 'pages#donate', as: 'donate'
  get 'sizechart', to: 'pages#sizechart', as: 'sizechart'
end
