class DashboardController < ApplicationController
  def index
    today_price_orders = GraphService.total_price_today
    week_orders = GraphService.total_price_week
    today_orders = GraphService.total_orders_today
    month_orders = GraphService.total_orders_month
    daily_total = GraphService.daily_price_this_week

    # Custom dashboard requirements:
    # 1. Total revenue (all-time completed orders)
    total_revenue = Order.where(status: "Completada").sum(:total).to_f.round(2)
    # 2. Total orders count (all statuses)
    total_orders = Order.count

    # 3. Stock warnings when a product variant has stock < 10, grouped by categories
    warnings = Variant.includes(product: :category)
                      .where("variants.stock < ?", 10)
                      .map do |v|
                        {
                          id: v.id,
                          product_id: v.product.id,
                          product_name: v.product.name,
                          category_name: v.product.category.name,
                          label: v.label,
                          stock: v.stock
                        }
                      end
    grouped_warnings = warnings.group_by { |w| w[:category_name] }

    orders = {
      today_price_orders: today_price_orders,
      today_orders: today_orders,
      week_orders: week_orders,
      month_orders: month_orders,
      daily_total: daily_total,
      most_requested_products: GraphService.most_requested_products,
      user_orders_placed: GraphService.user_orders_placed,
      total_revenue: total_revenue,
      total_orders: total_orders,
      stock_warnings: grouped_warnings
    }

    render json: orders
  end
end
