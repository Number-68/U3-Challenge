
require_relative 'ar.rb'



# modify products uabove 40
product_above_fourty = Product.where("stock_quantity > ?", 40)

product_above_fourty.each do |product|
    product.update(stock_quantity: product.stock_quantity + 1)
end
