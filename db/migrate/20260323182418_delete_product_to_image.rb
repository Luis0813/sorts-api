class DeleteProductToImage < ActiveRecord::Migration[7.2]
  def change
    remove_reference :images, :product, foreign_key: true, index: true  
  end
end
