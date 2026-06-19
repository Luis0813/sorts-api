class AddSectionToProduct < ActiveRecord::Migration[7.2]
  def change
    add_reference :products, :section, null: false, foreign_key: true
  end
end
