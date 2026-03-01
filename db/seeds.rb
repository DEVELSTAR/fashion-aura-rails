# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Clear existing data
puts "Clearing existing data..."
HeroSlide.delete_all
Post.delete_all
Subcategory.delete_all
Category.delete_all
Administrator.delete_all

puts "Creating categories..."
# Categories
categories = [
  { name: "Women" },
  { name: "Men" },
  { name: "Kids" },
  { name: "Accessories" }
]

created_categories = []
categories.each do |cat_data|
  category = Category.create!(cat_data)
  created_categories << category
  puts "Created category: #{category.name}"
end

puts "Creating subcategories..."
# Subcategories for Women
women_cat = created_categories.find { |c| c.name == "Women" }
women_subcategories = [
  { name: "Dresses", category: women_cat },
  { name: "Tops", category: women_cat },
  { name: "Denims", category: women_cat },
  { name: "Ethnic Wear", category: women_cat },
  { name: "Western Wear", category: women_cat },
  { name: "Sportswear", category: women_cat }
]

# Subcategories for Men
men_cat = created_categories.find { |c| c.name == "Men" }
men_subcategories = [
  { name: "Shirts", category: men_cat },
  { name: "T-Shirts", category: men_cat },
  { name: "Jeans", category: men_cat },
  { name: "Formal Wear", category: men_cat },
  { name: "Casual Wear", category: men_cat },
  { name: "Sportswear", category: men_cat }
]

# Subcategories for Kids
kids_cat = created_categories.find { |c| c.name == "Kids" }
kids_subcategories = [
  { name: "Boys Wear", category: kids_cat },
  { name: "Girls Wear", category: kids_cat },
  { name: "Baby Wear", category: kids_cat },
  { name: "School Uniforms", category: kids_cat }
]

# Subcategories for Accessories
acc_cat = created_categories.find { |c| c.name == "Accessories" }
acc_subcategories = [
  { name: "Bags", category: acc_cat },
  { name: "Shoes", category: acc_cat },
  { name: "Jewelry", category: acc_cat },
  { name: "Watches", category: acc_cat },
  { name: "Sunglasses", category: acc_cat }
]

all_subcategories = []
[women_subcategories, men_subcategories, kids_subcategories, acc_subcategories].each do |subcat_list|
  subcat_list.each do |subcat_data|
    subcategory = Subcategory.create!(subcat_data)
    all_subcategories << subcategory
    puts "Created subcategory: #{subcategory.name} (#{subcategory.category.name})"
  end
end

puts "Creating posts..."
# Sample posts for each subcategory
posts_data = [
  # Women's Dresses
  { title: "Floral Summer Dress", description: "Beautiful floral print summer dress perfect for casual outings", price: 1299, subcategory: all_subcategories.find { |s| s.name == "Dresses" } },
  { title: "Evening Gown", description: "Elegant evening gown for special occasions", price: 3999, subcategory: all_subcategories.find { |s| s.name == "Dresses" } },
  { title: "Cocktail Dress", description: "Stylish cocktail dress for parties and events", price: 2499, subcategory: all_subcategories.find { |s| s.name == "Dresses" } },
  
  # Women's Tops
  { title: "Casual T-Shirt", description: "Comfortable cotton t-shirt for everyday wear", price: 599, subcategory: all_subcategories.find { |s| s.name == "Tops" } },
  { title: "Formal Blouse", description: "Professional blouse for office wear", price: 999, subcategory: all_subcategories.find { |s| s.name == "Tops" } },
  { title: "Crop Top", description: "Trendy crop top for casual outings", price: 799, subcategory: all_subcategories.find { |s| s.name == "Tops" } },
  
  # Women's Denims
  { title: "Skinny Jeans", description: "Fashionable skinny jeans for women", price: 1599, subcategory: all_subcategories.find { |s| s.name == "Denims" } },
  { title: "Bootcut Jeans", description: "Classic bootcut jeans with perfect fit", price: 1799, subcategory: all_subcategories.find { |s| s.name == "Denims" } },
  { title: "Denim Jacket", description: "Stylish denim jacket for layering", price: 1999, subcategory: all_subcategories.find { |s| s.name == "Denims" } },
  
  # Men's Shirts
  { title: "Formal White Shirt", description: "Classic white formal shirt for business meetings", price: 1299, subcategory: all_subcategories.find { |s| s.name == "Shirts" } },
  { title: "Casual Check Shirt", description: "Comfortable check shirt for casual wear", price: 999, subcategory: all_subcategories.find { |s| s.name == "Shirts" } },
  { title: "Linen Shirt", description: "Breathable linen shirt for summer", price: 1499, subcategory: all_subcategories.find { |s| s.name == "Shirts" } },
  
  # Men's T-Shirts
  { title: "Graphic T-Shirt", description: "Cool graphic t-shirt for casual wear", price: 699, subcategory: all_subcategories.find { |s| s.name == "T-Shirts" } },
  { title: "Polo T-Shirt", description: "Classic polo t-shirt for smart casual look", price: 899, subcategory: all_subcategories.find { |s| s.name == "T-Shirts" } },
  { title: "V-Neck T-Shirt", description: "Comfortable v-neck t-shirt", price: 599, subcategory: all_subcategories.find { |s| s.name == "T-Shirts" } },
  
  # Men's Jeans
  { title: "Slim Fit Jeans", description: "Modern slim fit jeans for men", price: 1899, subcategory: all_subcategories.find { |s| s.name == "Jeans" } },
  { title: "Regular Fit Jeans", description: "Comfortable regular fit jeans", price: 1699, subcategory: all_subcategories.find { |s| s.name == "Jeans" } },
  { title: "Distressed Jeans", description: "Trendy distressed jeans for casual look", price: 2099, subcategory: all_subcategories.find { |s| s.name == "Jeans" } },
  
  # Kids Wear
  { title: "Girls Party Dress", description: "Beautiful party dress for girls", price: 899, subcategory: all_subcategories.find { |s| s.name == "Girls Wear" } },
  { title: "Boys Casual Shirt", description: "Comfortable casual shirt for boys", price: 699, subcategory: all_subcategories.find { |s| s.name == "Boys Wear" } },
  { title: "Baby Onesie", description: "Cute onesie for babies", price: 399, subcategory: all_subcategories.find { |s| s.name == "Baby Wear" } },
  
  # Accessories
  { title: "Leather Handbag", description: "Stylish leather handbag for women", price: 2999, subcategory: all_subcategories.find { |s| s.name == "Bags" } },
  { title: "Sports Shoes", description: "Comfortable sports shoes for daily wear", price: 1999, subcategory: all_subcategories.find { |s| s.name == "Shoes" } },
  { title: "Fashion Watch", description: "Elegant fashion watch for men and women", price: 2499, subcategory: all_subcategories.find { |s| s.name == "Watches" } },
  { title: "Sunglasses", description: "Stylish sunglasses for sun protection", price: 1299, subcategory: all_subcategories.find { |s| s.name == "Sunglasses" } }
]

posts_data.each_with_index do |post_data, index|
  post = Post.create!(post_data)
  puts "Created post #{index + 1}: #{post.title}"
end

puts "Creating hero slides..."
# Hero slides
hero_slides_data = [
  {
    title: "Summer Collection 2024",
    subtitle: "Up to 60% OFF on Selected Items",
    button_text: "Shop Now",
    button_url: "#group1",
    position: 1,
    active: true
  },
  {
    title: "Premium Fashion",
    subtitle: "Authentic Brands at Unbeatable Prices",
    button_text: "Explore",
    button_url: "#group1",
    position: 2,
    active: true
  },
  {
    title: "New Arrivals",
    subtitle: "Latest Trends Just Dropped",
    button_text: "View Collection",
    button_url: "#group1",
    position: 3,
    active: true
  },
  {
    title: "Flash Sale",
    subtitle: "Limited Time Offer - Extra 20% OFF",
    button_text: "Grab Deal",
    button_url: "#group1",
    position: 4,
    active: false  # Inactive for now
  },
  {
    title: "Ethnic Collection",
    subtitle: "Traditional Meets Modern",
    button_text: "Discover",
    button_url: "#group1",
    position: 5,
    active: false  # Inactive for now
  }
]

hero_slides_data.each_with_index do |slide_data, index|
  slide = HeroSlide.create!(slide_data)
  puts "Created hero slide #{index + 1}: #{slide.title}"
end

puts "Creating admin user..."
# Create admin user
begin
  Administrator.create!(
    email: "admin@example.com",
    password: "password",
    password_confirmation: "password"
  )
  puts "Created admin user: admin@example.com / password"
rescue => e
  puts "Admin user might already exist: #{e.message}"
end

puts "\n✅ Database seeding completed successfully!"
puts "\n📊 Summary:"
puts "- Categories: #{Category.count}"
puts "- Subcategories: #{Subcategory.count}"
puts "- Posts: #{Post.count}"
puts "- Hero Slides: #{HeroSlide.count}"
puts "- Admin Users: #{Administrator.count}"

puts "\n🌐 Access your website:"
puts "- Home Page: http://127.0.0.1:3000/"
puts "- Admin Panel: http://127.0.0.1:3000/admin"
puts "- Login: admin@example.com / password"

puts "\n📝 Next Steps:"
puts "1. Upload images for posts and hero slides through admin panel"
puts "2. Update hero slides with your own content and images"
puts "3. Add more products as needed"
puts "4. Customize pricing and descriptions"
