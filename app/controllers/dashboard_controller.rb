class DashboardController < ApplicationController
  def index
    today_price_orders = GraphService.total_price_today
    week_orders = GraphService.total_price_week
    today_orders = GraphService.total_orders_today
    month_orders = GraphService.total_orders_month
    daily_total = GraphService.daily_price_this_week
    orders = {
      today_price_orders:,
      today_orders:,
      week_orders:,
      month_orders:,
      daily_total:,
      most_requested_products: GraphService.most_requested_products,
      user_orders_placed: GraphService.user_orders_placed
    }

    render json: orders
  end
end
