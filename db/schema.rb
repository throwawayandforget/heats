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

ActiveRecord::Schema[8.1].define(version: 2026_01_06_201858) do
  create_table "lane_assignments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "lane_number"
    t.integer "participant_id", null: false
    t.integer "race_id", null: false
    t.datetime "updated_at", null: false
    t.index ["participant_id"], name: "index_lane_assignments_on_participant_id"
    t.index ["race_id", "lane_number"], name: "index_lane_per_race", unique: true
    t.index ["race_id", "participant_id"], name: "index_participant_per_race", unique: true
    t.index ["race_id"], name: "index_lane_assignments_on_race_id"
  end

  create_table "participants", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "races", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "distance_meters"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "results", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "participant_id", null: false
    t.integer "position"
    t.integer "race_id", null: false
    t.datetime "updated_at", null: false
    t.index ["participant_id"], name: "index_results_on_participant_id"
    t.index ["race_id"], name: "index_results_on_race_id"
  end

  add_foreign_key "lane_assignments", "participants"
  add_foreign_key "lane_assignments", "races"
  add_foreign_key "results", "participants"
  add_foreign_key "results", "races"
end
