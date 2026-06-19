class CreateOrders < ActiveRecord::Migration[7.2]
  def change
    create_table :orders do |t|
      t.references :user, null: false, foreign_key: true
      t.integer :status
      t.decimal :total, precision: 10, scale: 2
      t.string :number
      t.string :payment_method
      t.string :message
      t.text :image

      t.timestamps
    end
    add_index :orders, :number
  end
end
