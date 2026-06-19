class ProductsController < ApplicationController
  def index
    filtered_products = if params[:category_id].present? && params[:category_id] != "null"
      Product.includes(variants: :size).where(category_id: params[:category_id])
    else
      Product.includes(variants: :size).all
    end

    products_json = filtered_products.map do |product|
      images = product.image.present? ? [ { image: { url: product.image } } ] : []
      size_groups = product.variants.group_by(&:size)

      sizes_with_stock = size_groups.map do |size, variants|
        {
          id: size.id,
          label: size.label,
          stock: variants.sum(&:stock)
        }
      end
      {
        id: product.id,
        name: product.name,
        images: images,
        description: product.description,
        price: product.price,
        category_id: product.category_id,
        variants: {
          sizes: sizes_with_stock
        }
      }
    end

    render json: products_json
  end

  def create
    ActiveRecord::Base.transaction do
      product = Product.create!(product_params.slice(:name, :description, :price, :category_id, :image))

      if product_params[:variants].present?
        product_params[:variants].each do |variant_item|
          size = Size.find_or_create_by!(label: variant_item[:size])
          
          Variant.create!(
            product: product,
            size: size,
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
    product = Product.includes(variants: :size).find_by(id: params[:id])

    if product
      available_variants = product.variants.select { |v| v.stock.to_i > 0 }

      size = available_variants.map(&:size).uniq.map { |s| { id: s.id, name: s.label } }
      images = product.image.present? ? [ { image: { url: product.image } } ] : []
      variants_data = product.variants.map { |v| { size_id: v.size_id, stock: v.stock } }

      render json: {
        id: product.id,
        name: product.name,
        description: product.description,
        price: product.price,
        sizes: size,
        variants: variants_data,
        images: images
      }
    else
      render json: { error: "Product not found" }, status: :not_found
    end
  end

  def all_sizes
    render json: Size.all
  end

  def create_size
    size = Size.create!(label: params[:label])
    render json: size, status: :created
  rescue StandardError => e
    render json: { error: e.message }, status: :unprocessable_entity
  end

  private

  def product_params
    params.require(:product).permit(
      :name,
      :description,
      :price,
      :category_id,
      :image,
      variants: [ :size, :price, :stock ]
    )
  end
end
