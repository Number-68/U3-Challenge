require_relative 'ar.rb'
# deleting product already made.


puts Product.find_by(name: "Framwork_111").as_json


# missing one column
Product.find_by(name: "Framwork_111")&.destroy


puts Product.find_by(name: "Framwork_111").as_json