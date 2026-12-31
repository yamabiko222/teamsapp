class CreateRoles < ActiveRecord::Migration[8.1]
  def change
    create_table :roles do |t|
      t.references :recruitment, null: false, foreign_key: true
      t.string :name, null: false
      t.integer :required_hours
      t.boolean :new_role_ok, null: false, default: false

      t.timestamps
    end
  end
end
