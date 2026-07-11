class BagsItemsController < ApplicationController
  def create
    bag = find_or_create_bag
    @product = BagItem.create!(create_params.merge(bag_id: bag.id, quantity: 1))
    render json: @product, status: :ok
  end

  def update
    @item = BagItem.find(params[:id])
    @item.update!(update_params)
    render json: @item, status: :ok
  end

  private

  def find_or_create_bag
    if current_user
      current_user.bag || current_user.create_bag!
    elsif request.headers["X-Guest-UID"].present?
      guest_uid = request.headers["X-Guest-UID"]
      Bag.find_or_create_by!(guest_uid: guest_uid)
    else
      raise "No user or guest_uid provided"
    end
  end

  def create_params
    params.permit(:product_id, :size, :color)
  end

  def update_params
    params.permit(:quantity)
  end
end
