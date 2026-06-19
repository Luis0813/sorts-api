class ProductsController < ApplicationController
  def index
    sections = Section.includes(products: { variants: [ :size, :color ] })
    result = sections.map do |section|
      filtered_products = if params[:category_id].present?
        section.products.where(category_id: params[:category_id])
      else
        section.products
      end

      products_json = filtered_products.map do |product|
        color_groups = product.variants.group_by(&:color)
        images = product.product_images.includes(:image).as_json(include: :image)
        size_groups = product.variants.group_by(&:size)

        sizes_with_stock = size_groups.map do |size, variants|
          {
            id: size.id,
            label: size.label,
            stock: variants.sum(&:stock)
          }
        end
       color_with_stock = color_groups.map do |color, variants|
          {
            id: color.id,
            label: color.name,
            hex_code: color.hex_code,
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
          sizes: sizes_with_stock,
          color: color_with_stock
          }
        }
      end

      {
        id: section.id,
        name: section.name,
        description: section.description,
        products: products_json
      }
    end
    render json: result
  end

def create
  ActiveRecord::Base.transaction do
     product = Product.create!(product_params.slice(:name, :description, :price, :category_id, :section_id))

   if product_params[:variants].present?
     product_params[:variants].each do |variant_group|
       color_variant = Color.find_or_create_by!(
         name: variant_group[:color], 
         hex_code: variant_group[:hexCode]
       )

       variant_group[:sizes].each do |size_label|
         size = Size.find_or_create_by!(label: size_label)
         
         Variant.create!(
           product: product,
           color: color_variant,
           size: size,
           price: variant_group[:price],
           stock: variant_group[:stock]
         )
       end
     end
   end

   if product_params[:images].present?
     product_params[:images].each do |image_url|
      image = Image.create!(
         url: image_url
       )
       ProductImage.create!(
        product_id: product.id,
        image_id: image.id
       )
     end
  
   end

   render json: { message: "Todo creado correctamente", product: product }, status: :created
 end
  rescue StandardError => e
    render json: { error: e.message }, status: :unprocessable_entity
  end
  def show
    product = Product.includes(variants: [ :size, :color ]).find_by(id: params[:id])

    if product
      available_variants = product.variants.select { |v| v.stock.to_i > 0 }

      color = available_variants.map(&:color).uniq.map { |c| { id: c.id, name: c.name, hex_code: c.hex_code } }
      size = available_variants.map(&:size).uniq.map { |c| { id: c.id, name: c.label } }
      images = product.product_images.includes(:image).as_json(include: :image)
      variants_data = product.variants.map { |v| { color_id: v.color_id, size_id: v.size_id, stock: v.stock } }

      render json: {
        id: product.id,
        name: product.name,
        description: product.description,
        price: product.price,
        sizes: size,
        colors: color,
        variants: variants_data,
        images: images
      }
    else
      render json: { error: "Product not found" }, status: :not_found
    end
  end

  def sizes_by_color
    product = Product.includes(variants: [ :size, :color ]).find_by(id: params[:id])
    color_id = params[:color_id]

    if product && color_id.present?
      variants = product.variants.select { |v| v.color_id.to_s == color_id.to_s }
      sizes = variants
        .group_by(&:size)
        .map do |size, group|
          {
            id: size.id,
            label: size.label,
            stock: group.sum(&:stock)
          }
        end

      render json: { sizes: sizes }
    else
      render json: { error: "Product or color not found" }, status: :not_found
    end
  end

  private

  def product_params
    params.require(:product).permit(
      :name,
      :description,
      :price,
      :sex,
      :category_id,
      :section_id,
      :color_name,
      :color_hex,
      sizes: [],
      images: [],
      variants: [ :color, :hexCode, :price, :stock, sizes: [] ]
    )
  end
end
