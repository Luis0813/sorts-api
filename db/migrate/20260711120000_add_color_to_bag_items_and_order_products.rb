class AddColorToBagItemsAndOrderProducts < ActiveRecord::Migration[7.2]
  def change
    add_column :bag_items, :color, :string
    add_column :order_products, :color, :string
  end
end
