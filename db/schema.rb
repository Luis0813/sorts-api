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

ActiveRecord::Schema[7.2].define(version: 2026_07_11_120000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "app_configs", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "primary_color", default: "#EAB308", null: false
    t.string "secondary_color", default: "#171717", null: false
    t.string "background_color", default: "#171717", null: false
    t.string "font_color", default: "#FFFFFF", null: false
    t.string "secondary_font_color", default: "#A3A3A3", null: false
    t.string "button_bg_color", default: "#000000", null: false
    t.string "button_font_color", default: "#FFFFFF", null: false
    t.string "button_style", default: "rounded", null: false
    t.string "header_color", default: "#000000", null: false
    t.string "footer_color", default: "#000000", null: false
    t.string "footer_font_color", default: "#FFFFFF", null: false
    t.text "logo"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_app_configs_on_user_id", unique: true
  end

  create_table "bag_items", force: :cascade do |t|
    t.bigint "bag_id", null: false
    t.bigint "product_id", null: false
    t.integer "quantity"
    t.string "size"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "color"
    t.index ["bag_id"], name: "index_bag_items_on_bag_id"
    t.index ["product_id"], name: "index_bag_items_on_product_id"
  end

  create_table "bags", force: :cascade do |t|
    t.bigint "user_id"
    t.string "guest_uid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["guest_uid"], name: "index_bags_on_guest_uid", unique: true
    t.index ["user_id"], name: "index_bags_on_user_id"
  end

  create_table "categories", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "order_products", force: :cascade do |t|
    t.bigint "order_id", null: false
    t.bigint "product_id", null: false
    t.integer "quantity"
    t.decimal "price", precision: 10, scale: 2
    t.string "size"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "color"
    t.index ["order_id"], name: "index_order_products_on_order_id"
    t.index ["product_id"], name: "index_order_products_on_product_id"
  end

  create_table "orders", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.integer "status"
    t.decimal "total", precision: 10, scale: 2
    t.string "number"
    t.string "payment_method"
    t.string "message"
    t.text "image"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["number"], name: "index_orders_on_number"
    t.index ["user_id"], name: "index_orders_on_user_id"
  end

  create_table "products", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.float "base_price"
    t.text "image"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "sex"
    t.float "price"
    t.bigint "category_id", null: false
    t.index ["category_id"], name: "index_products_on_category_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "jti", default: "", null: false
    t.string "name"
    t.string "role", default: "user"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["jti"], name: "index_users_on_jti"
  end

  create_table "variants", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.string "label", null: false
    t.decimal "price"
    t.integer "stock"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id", "label"], name: "index_variants_on_product_id_and_label", unique: true
    t.index ["product_id"], name: "index_variants_on_product_id"
  end

  add_foreign_key "app_configs", "users"
  add_foreign_key "bag_items", "bags"
  add_foreign_key "bag_items", "products"
  add_foreign_key "bags", "users"
  add_foreign_key "order_products", "orders"
  add_foreign_key "order_products", "products"
  add_foreign_key "orders", "users"
  add_foreign_key "products", "categories"
  add_foreign_key "variants", "products"
end
