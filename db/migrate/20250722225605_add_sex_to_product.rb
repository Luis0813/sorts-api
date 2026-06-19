class AddSexToProduct < ActiveRecord::Migration[7.2]
  def change
    add_column :products, :sex, :string
  end
end
