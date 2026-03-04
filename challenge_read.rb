require_relative 'ar.rb'

number_of_products = Product.count

puts "There are #{number_of_products} in the products table."

# There are 77 in the products table.


number_of_associations = Product.reflect_on_all_associations.count

puts "There are #{number_of_associations} of associations"
# There are 1 of associations


name_of_association = Product.reflect_on_all_associations.map(&:name)
puts "The associated table name is: #{name_of_association}"
# the other associated table is the category table.


puts "-----The products above $10 that start with C-----"
puts Product.where("price > ?", 10).where("name LIKE ?", "C%").as_json


puts "-----The products of low quantity-----"
puts Product.where("stock_quantity < ?", 5).as_json








# finding category of the product Chocolade
puts "chocolade category-------------"
puts chocolade_category = Product.find_by(name: "Chocolade").category.name