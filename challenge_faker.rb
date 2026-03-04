
require_relative 'ar.rb'
# createing random categories and creating data for them.

10.times do

  category = Category.create(name: Faker::Commerce.department)

  10.times do
    Product.create(
      name: Faker::Commerce.product_name,
      description: Faker::Lorem.sentence,
      price: Faker::Commerce.price,
      stock_quantity: rand(1..50),
      category: category,
      created_at: Time.now,
      updated_at: Time.now)
  end
end
