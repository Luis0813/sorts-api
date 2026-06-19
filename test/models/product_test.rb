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
require "test_helper"

class ProductTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
