class CreateBags < ActiveRecord::Migration[7.2]
  def change
    create_table :bags do |t|
      t.references :user, null: true, foreign_key: true
      t.string :guest_uid
      t.timestamps
    end
    add_index :bags, :guest_uid, unique: true
  end
end
