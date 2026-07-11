class CreateAppConfigs < ActiveRecord::Migration[7.2]
  def change
    create_table :app_configs do |t|
      t.references :user, null: false, foreign_key: true, index: { unique: true }

      # General
      t.string :primary_color, default: "#EAB308", null: false
      t.string :secondary_color, default: "#171717", null: false
      t.string :background_color, default: "#171717", null: false
      t.string :font_color, default: "#FFFFFF", null: false
      t.string :secondary_font_color, default: "#A3A3A3", null: false

      # Buttons
      t.string :button_bg_color, default: "#000000", null: false
      t.string :button_font_color, default: "#FFFFFF", null: false
      t.string :button_style, default: "rounded", null: false

      # Header / Footer
      t.string :header_color, default: "#000000", null: false
      t.string :footer_color, default: "#000000", null: false
      t.string :footer_font_color, default: "#FFFFFF", null: false

      # Logo (stored as URL or base64)
      t.text :logo

      t.timestamps
    end
  end
end
