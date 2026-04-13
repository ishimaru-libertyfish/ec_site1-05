class ApplicationController < ActionController::Base
  include PriceCalculations
  
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  # ログイン後（管理者・ユーザー）の遷移先を設定
  def after_sign_in_path_for(resource)
    case resource
    when Admin
      mypage_path(resource)
    when User
      user_mypage_show_path(resource)# 一般ユーザーの場合の遷移先
    else
      root_path
    end
  end

  # ログアウト（管理者・ユーザー）後の遷移先を設定
  def after_sign_out_path_for(resource)
    root_path
  end

# ユーザがログインしている場合
  before_action :prepare_cart, if: :user_signed_in? # 追加

private

  # セッションのカート情報をユーザごとのDBカートにマージするメソッド
  def prepare_cart
    # find_or_create_byは、指定した条件でレコードを検索し、存在しなければDBに新規作成するメソッド
    cart = Cart.find_or_create_by(user_id: current_user.id)
  
  end


end
