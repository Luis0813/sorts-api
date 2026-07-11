class AppConfig < ApplicationRecord
  belongs_to :user

  VALID_BUTTON_STYLES = %w[rounded pill square].freeze

  validates :primary_color, :secondary_color, :background_color,
            :font_color, :secondary_font_color, :button_bg_color,
            :button_font_color, :header_color, :footer_color,
            :footer_font_color,
            format: { with: /\A#[0-9A-Fa-f]{6}\z/, message: "must be a valid hex color (e.g. #FF0000)" }

  validates :button_style, inclusion: { in: VALID_BUTTON_STYLES, message: "must be one of: #{VALID_BUTTON_STYLES.join(', ')}" }

  # Default values matching the current dark theme
  DEFAULTS = {
    primary_color: "#D32F2F",       # Crimson Red
    secondary_color: "#D32F2F",     # Crimson Red
    background_color: "#FFFFFF",    # White
    font_color: "#111827",          # Dark Slate
    secondary_font_color: "#4B5563",# Muted Gray
    button_bg_color: "#D32F2F",     # Crimson Red Button
    button_font_color: "#FFFFFF",   # White text
    button_style: "rounded",
    header_color: "#FFFFFF",        # White header
    footer_color: "#D32F2F",        # Crimson Red Footer
    footer_font_color: "#E5E7EB",   # Light Gray Footer Text
    logo: nil
  }.freeze

  def self.default_config
    new(DEFAULTS)
  end
end
