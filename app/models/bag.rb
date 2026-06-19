# == Schema Information
#
# Table name: bags
#
#  id         :bigint           not null, primary key
#  user_id    :bigint           not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Bag < ApplicationRecord
  belongs_to :user
  has_many :bag_items
end
