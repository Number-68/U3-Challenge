require_relative 'ar.rb'


#reading categories and printing rows


# challenge_faker_read.rb



Category.includes(:products).find_each do |category|
  puts "Category: #{category.name}"

  category.products.each do |product|
    puts "#{product.name} — $#{product.price}"
  end

  puts
end
