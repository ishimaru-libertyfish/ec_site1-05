class UserMypageController < ApplicationController
    # ログインユーザのみアクセス許可
  before_action :authenticate_user!

  def show
    #指定されたIDのユーザ情報を取得
    #@user = User.find(params[:id])
    @user = current_user
  end

  private

    # 許可するユーザ情報のパラメータ
    def user_params
      params.require(:user).permit(:email)
    end
    
end
