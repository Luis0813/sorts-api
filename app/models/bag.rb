# == Schema Information
#
# Table name: bags
#
#  id         :bigint           not null, primary key
#  user_id    :bigint
#  guest_uid  :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Bag < ApplicationRecord
  belongs_to :user, optional: true
  has_many :bag_items, dependent: :destroy

  validate :must_have_user_or_guest

  private

  def must_have_user_or_guest
    errors.add(:base, "Must have user_id or guest_uid") unless user_id.present? || guest_uid.present?
  end
end
