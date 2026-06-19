# == Schema Information
#
# Table name: orders
#
#  id             :bigint           not null, primary key
#  user_id        :bigint           not null
#  status         :integer
#  total          :decimal(10, 2)
#  number         :string
#  payment_method :string
#  message        :string
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#  image_id       :bigint           not null
#
require "test_helper"

class OrderTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
