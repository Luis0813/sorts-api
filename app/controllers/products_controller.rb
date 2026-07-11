class ProductsController < ApplicationController
  def index
    filtered_products = if params[:category_id].present? && params[:category_id] != "null"
      Product.includes(:variants).where(category_id: params[:category_id])
    else
      Product.includes(:variants).all
    end

    products_json = filtered_products.map do |product|
      images = product.image.present? ? [ { image: { url: product.image } } ] : []

      variants_data = product.variants.map do |variant|
        {
          id: variant.id,
          label: variant.label,
          price: variant.price,
          stock: variant.stock
        }
      end

      {
        id: product.id,
        name: product.name,
        images: images,
        description: product.description,
        price: product.price,
        category_id: product.category_id,
        variants: variants_data
      }
    end

    render json: products_json
  end

  def create
    ActiveRecord::Base.transaction do
      product = Product.create!(product_params.slice(:name, :description, :price, :category_id, :image))

      if product_params[:variants].present?
        product_params[:variants].each do |variant_item|
          Variant.create!(
            product: product,
            label: variant_item[:label],
            price: variant_item[:price],
            stock: variant_item[:stock].present? ? variant_item[:stock] : 999
          )
        end
      end

      render json: { message: "Todo creado correctamente", product: product }, status: :created
    end
  rescue StandardError => e
    render json: { error: e.message }, status: :unprocessable_entity
  end

  def show
    product = Product.includes(:variants).find_by(id: params[:id])

    if product
      available_variants = product.variants.select { |v| v.stock.to_i > 0 }

      variants_list = product.variants.map do |v|
        { id: v.id, label: v.label, price: v.price, stock: v.stock }
      end

      images = product.image.present? ? [ { image: { url: product.image } } ] : []

      render json: {
        id: product.id,
        name: product.name,
        description: product.description,
        price: product.price,
        variants: variants_list,
        images: images
      }
    else
      render json: { error: "Product not found" }, status: :not_found
    end
  end

  def all_variant_labels
    labels = Variant.distinct.pluck(:label).map.with_index { |label, i| { id: i + 1, label: label } }
    render json: labels
  end

  private

  def product_params
    params.require(:product).permit(
      :name,
      :description,
      :price,
      :category_id,
      :image,
      variants: [ :label, :price, :stock ]
    )
  end
end
