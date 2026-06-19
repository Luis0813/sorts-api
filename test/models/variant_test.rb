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
require "test_helper"

class VariantTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
