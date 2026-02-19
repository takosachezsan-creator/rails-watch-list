Rails.application.routes.draw do
  get "lists/index"
  get "lists/show"
  get "lists/new"
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # トップページをリスト一覧に設定（任意ですが便利です）
  root to: "lists#index"

  resources :lists, only: [ :index, :show, :new, :create ] do
    # ブックマークはリストに紐づくのでネスト
    resources :bookmarks, only: [ :new, :create ]
  end
  # 削除は単体で実行できるのでネストさせない
  resources :bookmarks, only: [ :destroy ]
end
