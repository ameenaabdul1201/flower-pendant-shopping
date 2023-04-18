Rails.application.routes.draw do
  devise_for :users
  
  get 'customize', to: 'pages#customize', as: 'customize'
  get 'mywishlist', to: 'pages#wishlist', as: 'wishlist'
  get 'payment', to: 'pages#payment', as: 'payment'
  post 'payment', to: 'pages#createpayment'
  get 'previousorders', to: 'pages#previousorders', as: 'previousorders'

  # Defines the root path route ("/")
  # root "articles#index"
  get 'home', to: 'pages#home', as: 'home'
  get 'giftmessage', to: 'pages#giftmessage', as: 'giftmessage'
  get 'admin_home' , to: 'pages#admin_home' , as: 'admin_home'
  get 'product_details', to: 'pages#product_details', as: 'product_details'
  get 'product_details/:id/edit', to: 'pages#edit', as: 'edit_product'
  patch 'product_details/:id', to: 'pages#update', as: 'update_product'
  get 'product_details/new', to: 'pages#newproduct', as: 'new_product'
  post 'product_details/new', to: 'pages#createproduct'
  delete 'product_details/:id', to: 'pages#destroy', as: 'destroy_product'

  get 'items' , to: 'pages#items' , as: 'items'
  get 'items/:id', to: 'pages#show', as: 'item'
  get 'birthmonth' , to: 'pages#birthmonth', as: 'birthmonth'
  get 'mycart', to: 'pages#cart', as: 'cart'
  get 'donate', to: 'pages#donate', as: 'donate'
  post 'donate', to: 'pages#adddonate'
  get 'sizechart', to: 'pages#sizechart', as: 'sizechart'
<<<<<<< HEAD
=======

>>>>>>> df75577d24dbb3a62e2c7c3e6de772edfa105b29
end
