Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token

  # 顧客側の商品一覧・詳細
  namespace :public do
    resources :items, only: [:index, :show]
  end

  # ヘルスチェック
  get "up" => "rails/health#show", as: :rails_health_check

  # PWA設定
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # トップページ（後で設定）
  # root "posts#index"
end