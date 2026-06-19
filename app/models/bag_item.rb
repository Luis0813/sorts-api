# == Schema Information
#
# Table name: bag_items
#
#  id         :bigint           not null, primary key
#  bag_id     :bigint           not null
#  product_id :bigint           not null
#  quantity   :integer
#  color      :string
#  size       :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class BagItem < ApplicationRecord
  belongs_to :bag
  belongs_to :product
end
