class AddProductIdToSections < ActiveRecord::Migration[7.2]
  def change
    add_reference :sections, :product, foreign_key: true
  end
end
