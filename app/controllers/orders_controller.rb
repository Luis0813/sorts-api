class OrdersController < ApplicationController
  before_action :authenticate_user!
  def index
    page = params[:page] || 1
    per = params[:per] || 10

    orders = current_user.orders
      .includes(order_product: { product: :image})
      .page(page).per(per)

    order_json = orders.map do |order|
      items = order.order_product.map do |op|
        product = op.product
        {
          id: product.id,
          name: product.name,
          description: product.description,
          price: product.price,
          images: product.images.map { |img| { url: img.url } },
          quantity: op.quantity,
          color: op.color,
          size: op.size
        }
      end

      {
        id: order.id,
        status: order.status,
        total: order.total,
        number: order.number,
        payment_method: order.payment_method,
        message: order.message,
        created_at: order.created_at,
        products: items
      }
    end

    render json: order_json
  end
  def create
    @image = Image.create!(params[:image])
    @order = Order.create!(create_params.merge(user_id: current_user.id))
    @total = 0
    params[:products].each do |product|
      @product = Product.find(product[:product_id])
      @total += @product[:price]
      OrderProduct.create!(order_id: @order.id, product_id: product[:product_id], quantity: product[:quantity], color: product[:color], size: product[:size])
    end
    @order.update!(total: @total)
    @image = OrderImage.create!(order_id: @order.id, image_id: @image.id)

    if current_user.bag
        BagItem.connection.execute("DELETE FROM bag_items WHERE bag_id = #{current_user.bag.id}")
    end
   render json: @order, status: :created
  end
  def create_params
    params.permit(:message, :payment_method, :status,)
  end
end
