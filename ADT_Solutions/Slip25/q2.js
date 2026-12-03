// Slip 25 Q2: BookDB: books (MongoDB)
// Paste into the mongosh shell
use BookDB
db.dropDatabase()

// i) Insert five documents
db.books.insertMany([
  { title: "Wings of Fire", author: "A.P.J. Abdul Kalam", year: 1999, price: 350 },
  { title: "Ignited Minds", author: "A.P.J. Abdul Kalam", year: 2002, price: 250 },
  { title: "The Guide", author: "R.K. Narayan", year: 1958, price: 300 },
  { title: "Five Point Someone", author: "Chetan Bhagat", year: 2004, price: 200 },
  { title: "The White Tiger", author: "Aravind Adiga", year: 2008, price: 400 }
])

// ii) Books by a specific author
db.books.find({ author: "A.P.J. Abdul Kalam" })

// iii) Books published in a specific year
db.books.find({ year: 2008 })
