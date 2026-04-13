class MypageController < ApplicationController
  before_action :authenticate_admin!
  def show
    # 指定されたIDの管理者情報を取得
    @admin = Admin.find(params[:id])
  end

  private
  
  def admin_params
    params.require(:admin).permit(:email)
  end

end
