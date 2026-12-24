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

ActiveRecord::Schema[8.1].define(version: 2026_12_24_090100) do
  create_table "consultations", force: :cascade do |t|
    t.integer "doctor_id", null: false
    t.datetime "last_activity_at", null: false
    t.datetime "ended_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["doctor_id"], name: "index_consultations_on_doctor_id"
  end

  create_table "doctors", force: :cascade do |t|
    t.string "name", null: false
    t.string "specialty", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["specialty"], name: "index_doctors_on_specialty"
  end

  create_table "messages", force: :cascade do |t|
    t.integer "consultation_id", null: false
    t.string "sender", null: false
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["consultation_id"], name: "index_messages_on_consultation_id"
    t.check_constraint "sender IN ('user', 'doctor')", name: "messages_sender_check"
  end

  add_foreign_key "consultations", "doctors"
  add_foreign_key "messages", "consultations"
end
