# db/seeds.rb

puts "Seeding database..."

# 1. Clear existing data
Variant.delete_all
Product.delete_all
Category.delete_all
Size.delete_all
User.delete_all

# 2. Create Admin User
admin_user = User.create!(
  name: "Admin Restaurante",
  email: "admin@restaurant.com",
  password: "password123",
  password_confirmation: "password123",
  role: "Admin"
)
puts "Created Admin User: #{admin_user.email}"

# 3. Create Categories
entradas = Category.create!(name: "Entradas")
platos_fuertes = Category.create!(name: "Platos Fuertes")
postres = Category.create!(name: "Postres")
bebidas = Category.create!(name: "Bebidas")
puts "Created categories."

# 4. Create Sizes
sz_individual = Size.create!(label: "Individual")
sz_familiar = Size.create!(label: "Familiar")
sz_porcion = Size.create!(label: "Porción")
sz_mediana = Size.create!(label: "Mediana")
sz_grande = Size.create!(label: "Grande")
sz_doble = Size.create!(label: "Doble")
puts "Created sizes."

# 5. Create Products & Variants

# Product 1: Hamburguesa Gourmet
hamburguesa = Product.create!(
  name: "Hamburguesa Gourmet",
  description: "Jugosa carne de res Angus (200g) a la parrilla, servida con lechuga fresca, tomate y pan brioche artesanal.",
  price: 12.00,
  category_id: platos_fuertes.id,
  image: "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=600&q=80"
)

# Product 1 Variants (Portions)
Variant.create!(product: hamburguesa, size: sz_individual, price: 10.00, stock: 50)
Variant.create!(product: hamburguesa, size: sz_doble, price: 15.00, stock: 30)
Variant.create!(product: hamburguesa, size: sz_familiar, price: 28.00, stock: 15)

# Product 2: Papas Fritas Crujientes
papas = Product.create!(
  name: "Papas Fritas Crujientes",
  description: "Papas cortadas a mano y fritas a la perfección con un toque de sal marina y romero fresco.",
  price: 4.50,
  category_id: entradas.id,
  image: "https://images.unsplash.com/photo-1573080496219-bb080dd4f877?auto=format&fit=crop&w=600&q=80"
)

# Product 2 Variants
Variant.create!(product: papas, size: sz_mediana, price: 4.00, stock: 100)
Variant.create!(product: papas, size: sz_grande, price: 6.00, stock: 60)

# Product 3: Tarta de Chocolate
tarta = Product.create!(
  name: "Tarta de Chocolate Caliente",
  description: "Esponjosa tarta de chocolate oscuro con corazón fundido de fudge, horneada al momento.",
  price: 5.00,
  category_id: postres.id,
  image: "https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=600&q=80"
)

# Product 3 Variants
Variant.create!(product: tarta, size: sz_porcion, price: 4.00, stock: 25)
Variant.create!(product: tarta, size: sz_doble, price: 7.50, stock: 20)

puts "Successfully seeded 3 products and their portion variants!"
