class BagsController < ApplicationController
  before_action :authenticate_user!

  def index
    @products = BagItem.includes(:product).where(bag_id: current_user.bag.id)
    @total = @products.sum { |item| item.product.price * item.quantity }
    render json: {
      total: @total,
      products: @products.as_json(include: :product)
    }
  end
end
