Rails.application.routes.draw do
  devise_for :users
  
  get 'customize', to: 'pages#customize', as: 'customize'
  get 'mywishlist', to: 'pages#wishlist', as: 'wishlist'
  get 'payment', to: 'pages#payment', as: 'payment'
  post 'payment', to: 'pages#createpayment'
  get 'previousorders', to: 'pages#previousorders', as: 'previousorders'

  # Defines the root path route ("/")
  # root "articles#index"
  get 'admin_home' , to: 'pages#admin_home' , as: 'admin_home'
  get 'product_details', to: 'pages#product_details', as: 'product_details'
  get 'product_details/:id/edit', to: 'pages#edit', as: 'edit_product'
  patch 'product_details/:id', to: 'pages#update', as: 'update_product'
  get 'product_details/new', to: 'pages#newproduct', as: 'new_product'
  post 'product_details/new', to: 'pages#createproduct'
  delete 'product_details/:id', to: 'pages#destroy', as: 'destroy_product'
  get 'customer_details', to: 'pages#customer_details', as: 'customer_details'
  delete 'customer_details/:id', to: 'pages#destroyuser', as: 'destroy_user'


  get 'items' , to: 'pages#items' , as: 'items'
  get 'items/:id', to: 'pages#show', as: 'item'
  get 'birthmonth' , to: 'pages#birthmonth', as: 'birthmonth'
  get 'mycart', to: 'pages#cart', as: 'cart'
  get 'donate', to: 'pages#donate', as: 'donate'
  get 'sizechart', to: 'pages#sizechart', as: 'sizechart'
 ramya-admin-user-pages


main
end
