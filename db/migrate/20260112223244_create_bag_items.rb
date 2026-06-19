class CreateBagItems < ActiveRecord::Migration[7.2]
  def change
    create_table :bag_items do |t|
      t.references :bag, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :quantity
      t.string :color
      t.string :size

      t.timestamps
    end
  end
end
