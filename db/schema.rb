# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_30_111722) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "recruitments", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "title", null: false
    t.text "purpose", null: false
    t.boolean "beginner_welcome", default: false, null: false
    t.integer "min_members", null: false
    t.integer "capacity", null: false
    t.integer "owner_weekly_hours"
    t.string "technologies"
    t.text "owner_experience"
    t.text "owner_goal"
    t.integer "status", default: 0, null: false
    t.integer "contact_tool"
    t.string "contact_url"
    t.datetime "submitted_at"
    t.datetime "reviewed_at"
    t.datetime "team_formed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_recruitments_on_user_id"
  end

  create_table "roles", force: :cascade do |t|
    t.bigint "recruitment_id", null: false
    t.string "name", null: false
    t.integer "required_hours"
    t.boolean "new_role_ok", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["recruitment_id"], name: "index_roles_on_recruitment_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "name", default: "", null: false
    t.boolean "admin", default: false, null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "recruitments", "users"
  add_foreign_key "roles", "recruitments"
end
