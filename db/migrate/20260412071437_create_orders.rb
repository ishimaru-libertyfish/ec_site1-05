class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.integer :quantity
      t.integer :price
      t.string :delivery_address

      t.timestamps
    end
  end
end
