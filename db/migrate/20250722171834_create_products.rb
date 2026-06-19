class CreateProducts < ActiveRecord::Migration[7.2]
  def change
    create_table :products do |t|
      t.string :name
      t.text :description
      t.float :base_price
      t.text :image
      t.timestamps
    end
  end
end
