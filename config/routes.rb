Rails.application.routes.draw do
  devise_for :users
  
  get 'customize', to: 'pages#customize', as: 'customize'
  get 'mywishlist', to: 'pages#wishlist', as: 'wishlist'
  get 'payment', to: 'pages#payment', as: 'payment'
  post 'payment', to: 'pages#createpayment'
  get 'previousorders', to: 'pages#previousorders', as: 'previousorders'

<<<<<<< HEAD
=======
  # Defines the root path route ("/")
  # root "articles#index"
  get 'items' , to: 'pages#items' , as: 'items'
  get 'items/:id', to: 'pages#show', as: 'item'
  get 'birthmonth' , to: 'pages#birthmonth', as: 'birthmonth'
  get 'mycart', to: 'pages#cart', as: 'cart'
  get 'donate', to: 'pages#donate', as: 'donate'
  get 'sizechart', to: 'pages#sizechart', as: 'sizechart'
>>>>>>> a57e58c1364e48a1822682c79c11fd17af55d98a
end
