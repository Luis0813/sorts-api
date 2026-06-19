class AddColorToImages < ActiveRecord::Migration[7.2]
  def change
    add_reference :images, :color, null: true, foreign_key: true
  end
end
