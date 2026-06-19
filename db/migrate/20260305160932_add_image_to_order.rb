class AddImageToOrder < ActiveRecord::Migration[7.2]
  def change
    add_reference :orders, :image, null: false, foreign_key: true
  end
end
