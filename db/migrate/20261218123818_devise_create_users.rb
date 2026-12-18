class DeviseCreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.string :email, null: false
      t.string :encrypted_password, null: false
      t.integer :role, default: 0, null: false

      t.string :confirmation_token
      t.timestamptz :confirmed_at
      t.timestamptz :confirmation_sent_at

      t.string :reset_password_token
      t.timestamptz :reset_password_sent_at

      t.timestamptz :remember_created_at

      t.string :authentication_token

      t.timestamps
    end

    add_index :users, :email, unique: true
    add_index :users, :confirmation_token, unique: true
    add_index :users, :reset_password_token, unique: true
    add_index :users, :authentication_token, unique: true
  end
end
