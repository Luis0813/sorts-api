class MakeProductIdNullableInImages < ActiveRecord::Migration[7.2]
  def change
    change_column :images, :product_id, :bigint, null: true
  end
end
