# app/controllers/line_items_controller.rb
class LineItemsController < ApplicationController               
  def create
    # ユーザーのカートを取得
    cart = current_user.cart
    
    # カートに同じ商品があるか確認
    line_item = cart.line_items.find_by(book_id: line_item_params[:book_id])
    
    if line_item
      # 同じ商品がある場合は数量を更新
      line_item.quantity += line_item_params[:quantity].to_i
    else
      # 同じ商品がない場合は新しいカートアイテムを作成
      line_item = cart.line_items.new(line_item_params)
    end

    if line_item.save
        redirect_to cart_path(current_user.cart), notice: '商品がカートに追加されました。'
    else
        redirect_to products_path, notice: '商品をカートに追加できませんでした。'
    end
  end
  
  def update
    # カート内の商品数量を更新するアクション
    line_item = LineItem.find(params[:id])
    if line_item.update(line_item_params)
      user_cart_calculation  # ユーザのカート合計金額を再計算
      redirect_to cart_path(current_user.cart), notice: '商品数量が更新されました。'
    else
      redirect_to cart_path(current_user.cart), notice: '商品数量の更新に失敗しました。'
    end
  end

  def destroy
    # カート内の商品を削除するアクション
    line_item = LineItem.find(params[:id])
    if line_item.destroy
      
      redirect_to cart_path(current_user.cart), notice: '商品がカートから削除されました。'
    else
      redirect_to cart_path(current_user.cart), notice: '商品をカートから削除できませんでした。'
    end
  end

  private

  def line_item_params
    params.require(:line_item).permit(:book_id, :quantity)
  end
end