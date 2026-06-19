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
require "test_helper"

class BagItemTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
