# == Schema Information
#
# Table name: products
#
#  id            :bigint           not null, primary key
#  product_name  :string
#  product_price :integer
#  quantity      :integer
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#
class Product < ApplicationRecord

    has_one_attached :product_image
    has_many(
        :cart_products,
        class_name: 'CartProduct',
        foreign_key: 'product_id',
        inverse_of: :product,
        dependent: :destroy
      )
      has_many :carts, through: :cart_products
    
    
    
end
