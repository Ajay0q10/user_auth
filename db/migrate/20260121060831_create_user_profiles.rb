class CreateUserProfiles < ActiveRecord::Migration[8.1]
  def change
    create_table :user_profiles do |t|
      t.integer :user_id
      t.string :name
      t.string :email
      t.string :role

      t.timestamps
    end
  end
end
