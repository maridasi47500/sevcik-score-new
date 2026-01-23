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

ActiveRecord::Schema[8.0].define(version: 2026_01_23_022758) do
  create_table "passages", force: :cascade do |t|
    t.string "description"
    t.string "title"
    t.integer "piece_id"
    t.string "endbar"
    t.string "beginbar"
    t.string "myscore"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "passagetype_id"
    t.string "notes"
  end

  create_table "passagetypes", force: :cascade do |t|
    t.string "title"
    t.string "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "pieces", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "key_signature"
    t.string "time_signature"
  end

  create_table "signatures", force: :cascade do |t|
    t.string "name"
    t.integer "passage_id"
    t.string "mykey"
    t.string "mytime"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end
end
