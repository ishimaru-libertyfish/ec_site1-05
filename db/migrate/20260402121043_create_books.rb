class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :book_name
      t.string :author_name
      t.date :issue_date
      t.string :product_display
      t.integer :price
      t.integer :status

      t.timestamps
    end
  end
end
