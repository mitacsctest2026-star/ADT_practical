// Slip 10 Q2: LibraryDB: books (MongoDB)
// Paste into the mongosh shell
use LibraryDB
db.dropDatabase()

// 1) Insert five documents
db.books.insertMany([
  { title: "1984", author: "George Orwell", price: 250 },
  { title: "The Hobbit", author: "J.R.R. Tolkien", price: 500 },
  { title: "Emma", author: "Jane Austen", price: 320 },
  { title: "Dracula", author: "Bram Stoker", price: 400 },
  { title: "Gitanjali", author: "Rabindranath Tagore", price: 200 }
])

// 2) All books
db.books.find()

// 3) Books costing more than 350
db.books.find({ price: { $gt: 350 } })

// 4) Update the price of "1984" to 320
db.books.updateOne({ title: "1984" }, { $set: { price: 320 } })
db.books.find({ title: "1984" })
