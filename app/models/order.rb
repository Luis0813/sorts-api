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
class Order < ApplicationRecord
  belongs_to :user
  has_many :order_product
  has_many :order_image
  has_many :products, through: :order_product
     enum status: {
    Pendiente: 0,
    'En progreso': 1,
    Cancelada: 2,
    Completada: 3,
    'En camino': 4,
    'Listo para tomar': 5
  }
end
