class CreateOrderProducts < ActiveRecord::Migration[7.2]
  def change
    create_table :order_products do |t|
      t.references :order, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :quantity
      t.decimal :price, precision: 10, scale: 2
      t.string :color
      t.string :size

      t.timestamps
    end
  end
end
