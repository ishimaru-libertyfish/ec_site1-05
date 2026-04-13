Rails.application.routes.draw do
  #get "orders/new"
  resources :orders, only: [:index, :new, :create] do 
    collection do
      post :confirm   # 注文確認
    end

    member do
      get :complete  # 注文完了
    end
  end
  
  #get "carts/show"
  #get "carts/index"
  resources :carts, only: [:show, :index] do
  # セッションカートに商品を追加、数量を更新、商品を削除するアクション
    collection do
      post :add_product  # セッションカートに商品を追加
    end
    member do
      delete :remove_item  # セッションカートから商品を削除
      post :update_quantity  # セッションカート内の商品数を変更
    end
  end

  resources :line_items, only: [:create, :update, :destroy]  # 追加

  resources :products, only: [:index, :show]
  #get "products/index"
  #get "products/show"
  get "user_mypage/show"
  #devise_for :users
  resources :books
  root to: "homes#top"
  #get "homes/top"
  #get "mypage/show"
  #devise_for :admins, scoped_views: true
  devise_for :admins, controllers: {
  sessions:      'admins/sessions',
  passwords:     'admins/passwords',
  registrations: 'admins/registrations'
}

devise_for :users, controllers: {
  sessions:      'users/sessions',
  passwords:     'users/passwords',
  registrations: 'users/registrations'
}

resources :mypage, only: [:show] # ユーザ情報の詳細表示

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
