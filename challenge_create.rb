require_relative 'ar.rb'



# Creating new entry.

puts "creating Framwork 16!"
Product.create(
    name: "Framwork_16", 
    description: "Customizable computer",
    price: 1500,
    stock_quantity: 12,
    category_id: 2,
    created_at: Time.now,
    updated_at: Time.now)



puts "Print out most recent record create."
puts Product.where("name = ?", "Framwork_16").as_json



# creating with different methods.

# .create()
Product.create(
    name: "Framwork_111", 
    description: "Customizable computer",
    price: 15092310,
    stock_quantity: 12,
    category_id: 2,
    created_at: Time.now,
    updated_at: Time.now)


# build first savve after
socks_product = Product.new(
    name: "Framwork_19", 
    description: "Customizable computer",
    price: 15000,
    stock_quantity: 12,
    category_id: 2,
    created_at: Time.now,
    updated_at: Time.now)


socks_product.valid?
socks_product.errors
socks_product.save


# create with error catching
Product.create!(
    name: "Framwork_17", 
    description: "Customizable computer",
    price: 1600,
    stock_quantity: 12,
    category_id: 2,
    created_at: Time.now,
    updated_at: Time.now)



# missing one column
puts "ADDDING MISSING COLUMN"
dog_toy_product = Product.new(
    name: "dry bone", 
    description: "dog toy",
    price: 15000,
    stock_quantity: 12,
    created_at: Time.now,
    updated_at: Time.now)

dog_toy_product.valid?
dog_toy_product.errors

if dog_toy_product.save 
    puts "save successful"
else
    puts "save failed: "
    puts dog_toy_product.errors.full_messages
end




 
