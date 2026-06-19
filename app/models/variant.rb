# == Schema Information
#
# Table name: variants
#
#  id         :bigint           not null, primary key
#  product_id :bigint           not null
#  color_id   :bigint           not null
#  size_id    :bigint           not null
#  price      :decimal(, )
#  stock      :integer
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Variant < ApplicationRecord
  belongs_to :product
  belongs_to :color
  belongs_to :size
  has_many_attached :images 
end
