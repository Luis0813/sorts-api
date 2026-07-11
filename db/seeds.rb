# db/seeds.rb

puts "Seeding database..."

# 1. Clear existing data in correct order due to foreign keys
OrderProduct.delete_all
Order.delete_all
BagItem.delete_all
Bag.delete_all
AppConfig.delete_all
Variant.delete_all
Product.delete_all
Category.delete_all
User.delete_all

# 2. Create Admin User
admin_user = User.create!(
  name: "StreetLevel Admin",
  email: "admin@streetlevel.com",
  password: "password123",
  password_confirmation: "password123",
  role: "Admin"
)
puts "Created Admin User: #{admin_user.email}"

# 3. Create Default AppConfig
AppConfig.create!(
  user: admin_user,
  primary_color: "#D32F2F",       # Crimson Red
  secondary_color: "#D32F2F",     # Crimson Red
  background_color: "#FFFFFF",    # White
  font_color: "#111827",          # Dark Slate
  secondary_font_color: "#4B5563",# Muted Gray
  button_bg_color: "#D32F2F",     # Crimson Red Button
  button_font_color: "#FFFFFF",   # White text
  button_style: "rounded",
  header_color: "#FFFFFF",        # White header
  footer_color: "#D32F2F",        # Crimson Red Footer
  footer_font_color: "#E5E7EB",   # Light Gray Footer Text
  logo: nil
)
puts "Created AppConfig appearance."

# 4. Create Categories
camisetas = Category.create!(name: "Camisetas")
franelillas = Category.create!(name: "Franelillas")
sudaderas = Category.create!(name: "Sudaderas")
joggers = Category.create!(name: "Joggers")
conjuntos = Category.create!(name: "Conjuntos")
puts "Created categories."

# 5. Create Products & Variants

# Product 1: Camiseta Tribal Black
p1 = Product.create!(
  name: "Camiseta Tribal Black",
  description: "Camiseta de corte oversized con estampado tribal en tinta de alta densidad. 100% algodón premium de alto gramaje.",
  price: 25.00,
  category_id: camisetas.id,
  image: "https://images.unsplash.com/photo-1521572267360-ee0c2909d518?auto=format&fit=crop&w=600&q=80"
)
# Seed size/color stock variants
%w[S M L XL].each do |size|
  %w[Negro Blanco].each do |color|
    Variant.create!(product: p1, label: "#{size} / #{color}", price: 25.00, stock: rand(5..20))
  end
end

# Product 2: Trackpants RSD Onix
p2 = Product.create!(
  name: "Trackpants RSD Onix",
  description: "Jogger ergonómico con bolsillos cargo, cordones elásticos ajustables y detalles reflectantes a contraste.",
  price: 45.00,
  category_id: joggers.id,
  image: "https://images.unsplash.com/photo-1542272604-787c3835535d?auto=format&fit=crop&w=600&q=80"
)
%w[S M L XL].each do |size|
  %w[Negro Gris-Oscuro].each do |color|
    Variant.create!(product: p2, label: "#{size} / #{color}", price: 45.00, stock: rand(2..15))
  end
end

# Product 3: Sudadera Dark Knight
p3 = Product.create!(
  name: "Sudadera Dark Knight",
  description: "Hoodie de alta elasticidad con capucha forrada, costuras planas ergonómicas y logo bordado en tono dorado.",
  price: 55.00,
  category_id: sudaderas.id,
  image: "https://images.unsplash.com/photo-1556821840-3a63f95609a7?auto=format&fit=crop&w=600&q=80"
)
%w[S M L XL].each do |size|
  %w[Negro Beige].each do |color|
    Variant.create!(product: p3, label: "#{size} / #{color}", price: 55.00, stock: rand(3..12))
  end
end

# Product 4: Conjunto RSD Aero
p4 = Product.create!(
  name: "Conjunto RSD Aero",
  description: "Conjunto a juego de camiseta premium y pantalón corto transpirable. Movimiento libre y estilo refinado.",
  price: 65.00,
  category_id: conjuntos.id,
  image: "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=600&q=80"
)
%w[S M L].each do |size|
  %w[Negro Blanco Beige].each do |color|
    Variant.create!(product: p4, label: "#{size} / #{color}", price: 65.00, stock: rand(1..8))
  end
end

puts "Successfully seeded clothing products and their variants!"
