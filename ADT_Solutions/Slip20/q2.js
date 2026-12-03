// Slip 20 Q2: CompanyDB: employees (MongoDB)
// Paste into the mongosh shell
use CompanyDB
db.dropDatabase()

// 1) Insert five documents
db.employees.insertMany([
  { name: "Alice", position: "Manager", salary: 75000 },
  { name: "Bob", position: "Developer", salary: 60000 },
  { name: "Carol", position: "Tester", salary: 45000 },
  { name: "David", position: "Designer", salary: 52000 },
  { name: "Eva", position: "Analyst", salary: 58000 }
])

// 2) All documents
db.employees.find()

// 3) Salary greater than 55000
db.employees.find({ salary: { $gt: 55000 } })

// 4) Update Bob's position
db.employees.updateOne({ name: "Bob" }, { $set: { position: "Senior Developer" } })
db.employees.find({ name: "Bob" })
