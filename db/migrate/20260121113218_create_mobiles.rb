class CreateMobiles < ActiveRecord::Migration[8.1]
  def change
    create_table :mobiles do |t|
      t.string :name
      t.integer :price

      t.timestamps
    end
  end
end
