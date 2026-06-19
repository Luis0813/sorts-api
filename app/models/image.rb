# frozen_string_literal: true

# == Schema Information
#
# Table name: images
#
#  id         :bigint           not null, primary key
#  url        :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  color_id   :bigint
#
class Image < ApplicationRecord
  belongs_to :product_images, optional: true
  belongs_to :color, optional: true
  validates :url, presence: true
end
