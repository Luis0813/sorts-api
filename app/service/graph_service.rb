# frozen_string_literal: true

class GraphService
  def self.total_price_today
    base.where(created_at: Time.zone.now.all_day).sum(:total).round(2)
  end

  def self.total_price_week
    base.where(created_at: Time.zone.now.all_week).sum(:total).round(2)
  end

  def self.total_orders_today
    base.where(created_at: Time.zone.now.all_day).count
  end

  def self.total_orders_month
    base.where(created_at: Time.zone.now.all_month).count
  end

  def self.daily_price_this_week
    orders = base.where(created_at: Time.zone.now.all_week)
    grouped = orders.group_by { |order| order.created_at.to_date }

    Date.current.all_week.index_with do |day|
      (grouped[day]&.sum(&:total) || 0).round(2)
    end
  end

  def self.most_requested_products
    Product
      .select("products.*, COUNT(order_products.id) AS times_ordered")
      .joins(:order_products)
      .where(order_products: { created_at: Time.current.all_month })
      .group("products.id")
      .order("times_ordered DESC")
      .limit(5)
  end

  def self.user_orders_placed
    User
      .select("users.*, COUNT(orders.id) AS orders_placed")
      .joins(:orders)
      .where(orders: { created_at: Time.current.all_month, status: "Completada" })
      .group("users.id")
      .order("orders_placed DESC")
      .limit(20)
  end

  def self.base
    Order.where(status: "Completada")
  end
end
