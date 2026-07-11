# == Schema Information
#
# Table name: users
#
#  id                 :bigint           not null, primary key
#  email              :string           default(""), not null
#  encrypted_password :string           default(""), not null
#  jti                :string           default(""), not null
#  name               :string
#  role               :string           default(NULL)
#  created_at         :datetime         not null
#  updated_at         :datetime         not null
#
class User < ApplicationRecord
  include Devise::JWT::RevocationStrategies::JTIMatcher

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: self

  has_one :bag, dependent: :destroy
  has_one :app_config, dependent: :destroy
  has_many :orders, dependent: :destroy

  enum :role, { Repartidor: "Delivery", Admin: "Admin", Cliente: "Cliente" }

  after_create :create_user_bag

  private

  def create_user_bag
    create_bag!
  end
end
