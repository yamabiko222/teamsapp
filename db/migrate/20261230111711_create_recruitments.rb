class CreateRecruitments < ActiveRecord::Migration[8.1]
  def change
    create_table :recruitments do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title, null: false
      t.text :purpose, null: false
      t.boolean :beginner_welcome, null: false, default: false
      t.integer :min_members, null: false
      t.integer :capacity, null: false
      t.integer :owner_weekly_hours
      t.string :technologies
      t.text :owner_experience
      t.text :owner_goal
      t.integer :status, null: false, default: 0
      t.integer :contact_tool
      t.string :contact_url
      t.datetime :submitted_at
      t.datetime :reviewed_at
      t.datetime :team_formed_at

      t.timestamps
    end
  end
end
