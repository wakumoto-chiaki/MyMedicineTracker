Rails.application.routes.draw do
  get "medicines/index"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"
  
  resources :medicines, only: [:index, :show, :new, :create, :edit, :update, :destroy]
  #↑ブラウザで /medicines にアクセスすると、MedicinesControllerのindexアクションが呼ばれるという道筋（ルート）が作られる。
  
  root 'static_pages#top'
  resources :users, only: [:new, :create]
  get 'login', to: 'user_sessions#new'
  delete 'logout', to: 'user_sessions#destroy'
  post 'login', to: 'user_sessions#create'
  delete 'logout', to: 'user_sessions#destroy'
  #ユーザー目線で直感的なURLにしたいからloginとlogoutは上記のような書き方。URLが/loginになる。


end
