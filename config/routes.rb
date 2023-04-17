Rails.application.routes.draw do
  devise_for :users
  
  get 'customize', to: 'pages#customize', as: 'customize'
  get 'mywishlist', to: 'pages#wishlist', as: 'wishlist'
  get 'payment', to: 'pages#payment', as: 'payment'
  post 'payment', to: 'pages#createpayment'
  get 'previousorders', to: 'pages#previousorders', as: 'previousorders'

end
