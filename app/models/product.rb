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
<<<<<<< HEAD
=======
    has_one_attached :product_image
>>>>>>> a57e58c1364e48a1822682c79c11fd17af55d98a
end
