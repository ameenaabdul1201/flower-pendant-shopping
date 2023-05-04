Rails.application.routes.draw do

  devise_for :users
  root to: "pages#home"
  get 'customize', to: 'pages#customize', as: 'customize' 
  post 'customize', to: 'pages#createrequest' 
  get 'request_admin', to: 'pages#request_admin', as: 'request_admin' 
  get 'request_admin/:id/edit', to: 'pages#edit_request', as: 'edit_request' 
  patch 'request_admin/:id', to: 'pages#update_request', as: 'update_request'
  delete 'request_admin/:id', to: 'pages#destroy_request', as: 'destroy_request'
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
  get 'donation_details', to: 'pages#donation_details', as: 'donation_details' 
  get 'product_details/:id/edit', to: 'pages#edit', as: 'edit_product' 
  patch 'product_details/:id', to: 'pages#update', as: 'update_product'
  get 'product_details/new', to: 'pages#newproduct', as: 'new_product'
  post 'product_details/new', to: 'pages#createproduct'
  delete 'product_details/:id', to: 'pages#destroy', as: 'destroy_product'

  get 'items' , to: 'pages#items' , as: 'items' 
  get 'items/:id', to: 'pages#show', as: 'item' 
  get 'cart', to: 'pages#cart', as: 'cart' 
  post 'items/:id', to: 'pages#addcart' 
  delete 'cart/:id', to: 'pages#remove_from_cart', as:'remove_from_cart' 
  get 'birthmonth' , to: 'pages#birthmonth', as: 'birthmonth' 
  get 'donate', to: 'pages#donate', as: 'donate' 
  post 'donate', to: 'pages#adddonate' 
  get 'sizechart', to: 'pages#sizechart', as: 'sizechart' 
  get 'customer_details', to: 'pages#customer_details', as: 'customer_details' 
  delete 'customer_details/:id', to: 'pages#destroyuser', as: 'destroy_user'
  

end
