# == Schema Information
#
# Table name: order_images
#
#  id         :bigint           not null, primary key
#  order_id   :bigint           not null
#  image_id   :bigint           not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
require "test_helper"

class OrderImageTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
