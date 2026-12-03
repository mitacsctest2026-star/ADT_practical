// Slip 18 Q2: ShopDB: products (MongoDB)
// Paste into the mongosh shell
use ShopDB
db.dropDatabase()

// 1) Insert five documents
db.products.insertMany([
  { name: "Laptop", price: 45000 }, { name: "Mobile", price: 15000 },
  { name: "Mouse", price: 500 }, { name: "TV", price: 30000 }, { name: "Fan", price: 2000 }
])

// 2) Products priced above 10,000
db.products.find({ price: { $gt: 10000 } })

// 3) Product named Laptop
db.products.find({ name: "Laptop" })

// 4) Delete Mobile
db.products.deleteOne({ name: "Mobile" })
db.products.find()
