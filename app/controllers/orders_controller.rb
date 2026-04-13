class OrdersController < ApplicationController
  def new
    @order = Order.new   # 新しい注文オブジェクトを作成
    @line_items = current_user.cart.line_items.includes(:book)  # カート内の商品情報を取得

    user_cart_calculation

  end

  # 注文内容の確認画面
  def confirm
    @order = Order.new(order_params)  # 注文オブジェクトを新規作成
    @order.user_id = current_user.id  # 現在のユーザーIDを紐付け
    # カート内のアイテムを取得
    @line_item = current_user.cart.line_items.includes(:book)
  
    @line_item.each do |item|
      # build を使うとオブジェクトが作成され order_id カラムが自動的にセットされる
      @order.order_details.build(
        book_id: item.book_id,
        count: item.quantity,
        price: item.book.price
      )
    end
    # 個々の商品の小計を配列で作る（モジュールのメソッドを使う場合）
    item_totals = @order.order_details.map do |detail|
      calculate_item_total(detail.price, detail.count)
    end

    # 合計金額をセット
    puts "item_totals: #{item_totals.inspect}"  # デバッグ用に小計の配列を出力
    @order.price = calculate_total_sum(item_totals)
    puts "order.price: #{@order.price}"  # デバッグ用に注文の合計金額を出力

    if !@order.valid?
      # バリデーションNGなら入力画面に戻る
      redirect_to new_order_path, alert: "注文内容に誤りがあります。"
    end
  end

  def create
    @order = Order.new(order_params)
    @order.user_id = current_user.id # 現在のユーザーIDを紐付け(不正な値を防ぐため)

    # 親の注文データを保存し、IDを確定させる
    if @order.save
      # カート内の商品を注文詳細として即座にデータベースに保存
      current_user.cart.line_items.each do |item|
        OrderDetail.create(
          order_id: @order.id,
          book_id: item.book_id,
          count: item.quantity,
          price: item.book.price
        )
      end
      # カートのアイテムを空にする
      current_user.cart.line_items.destroy_all # カート内のアイテムを全て削除
    
      redirect_to complete_order_path(@order)     # 登録が完了したら注文完了ページへ遷移
    else
      redirect_to new_order_path, alert: "注文内容に誤りがあります。" 
    end
  end

  # 注文完了
  def complete
    @order = Order.find(params[:id])
  end

  def index
    @orders = current_user.orders.order(created_at: :desc)  # ユーザーに紐付いた注文履歴を表示
  end

  private

  # 許可する注文パラメータの設定（ストロングパラメータ）
  #def order_params
  #  params.require(:order).permit(:delivery_address, :count, :price)
  #end

  def order_params
    params.require(:order).permit(:delivery_address, :count, :price)
  end

  # 合計金額を計算
  def cal_total_price(price, count)
    return price * count  # 商品価格と個数を掛けて合計金額を返す
  end

  

end
