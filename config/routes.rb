Rails.application.routes.draw do
  devise_for :users
  resources :users, only: [:show] 
  resources :tweets
  root 'tweets#index'
 
  
patch 'tweets/:id' => 'tweets#update'
delete 'tweets/:id' => 'tweets#destroy'
get 'tweets/:id/edit' => 'tweets#edit'

 end


