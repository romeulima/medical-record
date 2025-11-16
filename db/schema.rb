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

ActiveRecord::Schema[8.0].define(version: 2025_11_16_151000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "episodes", force: :cascade do |t|
    t.bigint "patient_id", null: false
    t.text "chief_complaint", null: false
    t.integer "triage_level", null: false
    t.string "unit", null: false
    t.integer "status", default: 0, null: false
    t.datetime "admitted_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["admitted_at"], name: "index_episodes_on_admitted_at"
    t.index ["patient_id"], name: "index_episodes_on_patient_id"
    t.index ["status"], name: "index_episodes_on_status"
    t.index ["triage_level"], name: "index_episodes_on_triage_level"
  end

  create_table "events", force: :cascade do |t|
    t.bigint "episode_id", null: false
    t.integer "kind", null: false
    t.text "description", null: false
    t.string "performed_by", null: false
    t.datetime "performed_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["episode_id"], name: "index_events_on_episode_id"
    t.index ["kind"], name: "index_events_on_kind"
    t.index ["performed_at"], name: "index_events_on_performed_at"
  end

  create_table "patients", force: :cascade do |t|
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.string "document", null: false
    t.date "birth_date", null: false
    t.string "phone", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["document"], name: "index_patients_on_document", unique: true
  end

  add_foreign_key "episodes", "patients"
  add_foreign_key "events", "episodes"
end
