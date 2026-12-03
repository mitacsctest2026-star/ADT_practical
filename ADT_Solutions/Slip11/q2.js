// Slip 11 Q2: StockDB: Product (MongoDB)
// Paste into the mongosh shell
use StockDB
db.dropDatabase()

// Sample data
db.Product.insertMany([
  { name: "Pen", category: "Stationery", price: 20, stock: 200 },
  { name: "Notebook", category: "Stationery", price: 60, stock: 15 },
  { name: "Headphones", category: "Electronics", price: 1500, stock: 12 },
  { name: "Mixer", category: "Appliances", price: 3500, stock: 30 },
  { name: "Laptop", category: "Electronics", price: 45000, stock: 5 }
])

// 1. Price greater than 1000
db.Product.find({ price: { $gt: 1000 } })

// 2. Not in Stationery
db.Product.find({ category: { $ne: "Stationery" } })

// 3. Stock less than 20
db.Product.find({ stock: { $lt: 20 } })

// 4. Price between 100 and 5000
db.Product.find({ price: { $gte: 100, $lte: 5000 } })
