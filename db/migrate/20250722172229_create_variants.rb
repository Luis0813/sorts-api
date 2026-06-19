class CreateVariants < ActiveRecord::Migration[7.2]
  def change
    create_table :variants do |t|
      t.references :product, null: false, foreign_key: true
      t.references :color, null: false, foreign_key: true
      t.references :size, null: false, foreign_key: true
      t.decimal :price
      t.integer :stock

      t.timestamps
    end
      add_index :variants, [ :product_id, :color_id, :size_id ], unique: true
  end
end
