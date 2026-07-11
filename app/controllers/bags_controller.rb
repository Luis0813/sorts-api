class BagsController < ApplicationController
  def index
    bag = find_bag
    return render json: { total: 0, products: [] } unless bag

    @products = BagItem.includes(:product).where(bag_id: bag.id)
    @total = @products.sum { |item| item.product.price * item.quantity }
    render json: {
      total: @total,
      products: @products.as_json(include: :product)
    }
  end

  private

  def find_bag
    if current_user
      current_user.bag
    elsif request.headers["X-Guest-UID"].present?
      Bag.find_by(guest_uid: request.headers["X-Guest-UID"])
    end
  end
end
