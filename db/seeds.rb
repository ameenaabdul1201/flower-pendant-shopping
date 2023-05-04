# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)
admin = User.create!(
  email: "admin@email.com",
  password: "adminuser",
  admin_user: true
)

ameena = User.create!(
  email: "ameena@email.com",
  password: "ameena"
)

keerthi = User.create!(
  email: "keerthi@email.com",
  password: "keerthi"
)

hema = User.create!(
  email: "hema@email.com",
  password: "hemasri"
)

ramya = User.create!(
  email: "ramya@email.com",
  password: "ramyan"
)

product_1 = Product.create!(
    product_name: 'Oval framed red rose pendant',
    product_price: 30,
    quantity: 1  
  )
product_1.product_image.attach(io:File.open(Rails.root.join('app/assets/images/1.0.jpg')),
filename: '1.0.jpg')

product_2 = Product.create!(
    product_name: 'Moon framed purple daisy pendant',
    product_price: 50,
    quantity: 1
)
product_2.product_image.attach(io:File.open(Rails.root.join('app/assets/images/2.0.jpg')),
filename: '2.0.jpg')

product_3 = Product.create!(
    product_name: 'Diamond framed Chrysanthemum pendant',
    product_price: 50,
    quantity: 1
  )
product_3.product_image.attach(io:File.open(Rails.root.join('app/assets/images/3.0.jpg')),
filename: '3.0.jpg')

product_4 = Product.create!(
    product_name: 'Heart framed red rose pendant',
    product_price: 50,
    quantity: 1
)
product_4.product_image.attach(io:File.open(Rails.root.join('app/assets/images/4.0.jpg')),
filename: '4.0.jpg')

product_5 = Product.create!(
    product_name: 'Flower framed Daisy pendant',
    product_price: 50,
    quantity: 1
)
product_5.product_image.attach(io:File.open(Rails.root.join('app/assets/images/5.0.jpg')),
filename: '5.0.jpg')

ameena_cart =  Cart.create!(
  product_name: 'Flower framed daisy pendant',
  price: 80,
  user: ameena
)

ameena_cart.products << [product_1, product_2]



