class CreateUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|
      t.string :email,              null: false, default: ""
      t.string :encrypted_password, null: false, default: ""
      t.string :jti,               null: false, default: ""
      t.string :name
      t.string :role,              default: "user"
      t.timestamps null: false
    end

    add_index :users, :email, unique: true
    add_index :users, :jti
  end
end
