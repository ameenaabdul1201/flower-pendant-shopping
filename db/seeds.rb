# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)
Product.create!(
    product_name: 'Oval framed red rose pendant',
    product_price: 30,
    quantity: 1  
  )
Product.create!(
    product_name: 'Moon framed purple daisy pendant',
    product_price: 50,
    quantity: 1
)
Product.create!(
    product_name: 'Diamond framed Chrysanthemum pendant',
    product_price: 50,
    quantity: 1
  )
Product.create!(
    product_name: 'Heart framed red rose pendant',
    product_price: 50,
    quantity: 1
)
Product.create!(
    product_name: 'Diamond framed Chrysanthemum pendant',
    product_price: 50,
    quantity: 1
)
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

