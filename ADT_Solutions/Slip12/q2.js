// Slip 12 Q2: Sales system (MongoDB)
// Paste into the mongosh shell
use SalesDB
db.dropDatabase()

// 1. Five documents in each collection
db.products.insertMany([
  { _id: "P1", name: "Laptop", price: 45000, stock: 10 }, { _id: "P2", name: "Mobile", price: 15000, stock: 25 },
  { _id: "P3", name: "Mouse", price: 500, stock: 100 }, { _id: "P4", name: "Printer", price: 9000, stock: 8 },
  { _id: "P5", name: "Keyboard", price: 900, stock: 50 }
])
db.customers.insertMany([
  { _id: "C1", name: "Amit", city: "Pune" }, { _id: "C2", name: "Neha", city: "Mumbai" },
  { _id: "C3", name: "Ravi", city: "Nashik" }, { _id: "C4", name: "Sita", city: "Pune" },
  { _id: "C5", name: "John", city: "Delhi" }
])
db.orders.insertMany([
  { _id: "O1", customer_id: "C1", items: [{ product_id: "P1", qty: 1 }], value: 45000 },
  { _id: "O2", customer_id: "C2", items: [{ product_id: "P2", qty: 1 }], value: 15000 },
  { _id: "O3", customer_id: "C3", items: [{ product_id: "P3", qty: 4 }], value: 2000 },
  { _id: "O4", customer_id: "C4", items: [{ product_id: "P4", qty: 1 }], value: 9000 },
  { _id: "O5", customer_id: "C5", items: [{ product_id: "P5", qty: 2 }], value: 1800 }
])
db.invoices.insertMany([
  { _id: "I1", order_id: "O1", amount: 45000 }, { _id: "I2", order_id: "O2", amount: 15000 },
  { _id: "I3", order_id: "O3", amount: 2000 }, { _id: "I4", order_id: "O4", amount: 9000 },
  { _id: "I5", order_id: "O5", amount: 1800 }
])

// 2. All products in the inventory
db.products.find()

// 3. Orders with value > 10000
db.orders.find({ value: { $gt: 10000 } })
