class DeleteProductToBag < ActiveRecord::Migration[7.2]
  def change
    remove_reference :bags, :product, foreign_key: true
  end
end
