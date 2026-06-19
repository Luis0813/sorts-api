# == Schema Information
#
# Table name: sections
#
#  id          :bigint           not null, primary key
#  name        :string
#  description :text
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#  product_id  :bigint
#
class Section < ApplicationRecord
      has_many :products
end
