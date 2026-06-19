class BagsItemsController < ApplicationController
  before_action :authenticate_user!
  def create
    @product = BagItem.create!(create_params.merge(bag_id: current_user.bag.id, quantity: 1))
    render json: @product, status: :ok
  end
  def update
   @item = BagItem.find(params[:id])
   @item.update!(update_params)
   render json: @item, status: :ok
  end
  def create_params
    params.permit(:product_id, :color, :size)
  end
  def update_params
    params.permit(:quantity)
  end
end
