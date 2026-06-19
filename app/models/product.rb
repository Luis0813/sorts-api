# == Schema Information
#
# Table name: products
#
#  id          :bigint           not null, primary key
#  name        :string
#  description :text
#  base_price  :float
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#  sex         :string
#  price       :float
#  category_id :bigint           not null
#  section_id  :bigint           not null
#

class Product < ApplicationRecord
  has_many :variants, dependent: :destroy
  has_many :product_images
  has_many :bag_item, dependent: :destroy
  belongs_to :section
end
