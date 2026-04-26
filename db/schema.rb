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

ActiveRecord::Schema[8.1].define(version: 2026_04_25_091802) do
  create_table "events", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "event_type"
    t.integer "match_id", null: false
    t.integer "minute"
    t.integer "player_id", null: false
    t.datetime "updated_at", null: false
    t.index ["match_id"], name: "index_events_on_match_id"
    t.index ["player_id"], name: "index_events_on_player_id"
  end

  create_table "matches", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "match_date"
    t.string "title"
    t.datetime "updated_at", null: false
  end

  create_table "players", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.string "position"
    t.datetime "updated_at", null: false
  end

  create_table "todos", force: :cascade do |t|
    t.boolean "completed"
    t.datetime "created_at", null: false
    t.string "todo_name"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "events", "matches"
  add_foreign_key "events", "players"
end
