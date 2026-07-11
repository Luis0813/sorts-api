class OrdersController < ApplicationController
  before_action :authenticate_user!

  def index
    page = params[:page] || 1
    per = params[:per] || 10

    orders = current_user.orders
      .includes(order_product: :product)
      .page(page).per(per)

    order_json = orders.map do |order|
      items = order.order_product.map do |op|
        product = op.product
        {
          id: product.id,
          name: product.name,
          description: product.description,
          price: product.price,
          images: product.image.present? ? [ { url: product.image } ] : [],
          quantity: op.quantity,
          size: op.size,
          color: op.color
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
    image_url = nil
    if params[:image].present?
      image_url = if params[:image].is_a?(String)
        params[:image]
      elsif params[:image].is_a?(Hash) && params[:image][:url].present?
        params[:image][:url]
      end
    end

    @order = Order.new(create_params.merge(user_id: current_user.id))
    @order.image = image_url if image_url

    ActiveRecord::Base.transaction do
      @order.save!
      @total = 0
      params[:products].each do |product|
        @product = Product.find(product[:product_id])
        @total += @product.price * product[:quantity].to_i
        OrderProduct.create!(
          order_id: @order.id,
          product_id: product[:product_id],
          quantity: product[:quantity],
          size: product[:size],
          color: product[:color]
        )
      end
      @order.update!(total: @total)

      if current_user.bag
        current_user.bag.bag_items.destroy_all
      end
    end

    render json: @order, status: :created
  rescue StandardError => e
    render json: { error: e.message }, status: :unprocessable_entity
  end

  private

  def create_params
    params.permit(:message, :payment_method, :status)
  end
end
