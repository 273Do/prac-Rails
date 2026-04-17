Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token

  resource :sign_up

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  # HPPTメソッド パス、コントローラー名#アクション
  # アクションはできるだけ決められたものを使う https://railsguides.jp/getting_started.html#crud%E3%81%AE%E3%83%AB%E3%83%BC%E3%83%86%E3%82%A3%E3%83%B3%E3%82%B0
  # get("/products", { to: "products#index" }) # 以下と同義
  # get "/products", to: "products#index" # ProductsControllerのindexアクションにルーティング
  # post "/products", to: "products#create"
  # get "/products/:id", to: "products#show"

  root "products#index" # ルートパスをProductsControllerのindexアクションに設定

  # シンボルは一度生成されると同じ領域をずっと使う
  resources :products # 用意されているルーティングを一括で定義する便利なメソッド(一部しか使わない場合は使用しない)
end
