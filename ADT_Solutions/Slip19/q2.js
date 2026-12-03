// Slip 19 Q2: SchoolDB: students (MongoDB)
// Paste into the mongosh shell
use SchoolDB
db.dropDatabase()

// 1) Insert five documents
db.students.insertMany([
  { name: "Ankit", class: 10, marks: 75 },
  { name: "Priya", class: 10, marks: 91 },
  { name: "Rohan", class: 9, marks: 84 },
  { name: "Sneha", class: 10, marks: 68 },
  { name: "Kunal", class: 8, marks: 79 }
])

// 2) Students in class 10
db.students.find({ class: 10 })

// 3) Marks greater than 80
db.students.find({ marks: { $gt: 80 } })

// 4) Update Ankit's marks to 82
db.students.updateOne({ name: "Ankit" }, { $set: { marks: 82 } })
db.students.find({ name: "Ankit" })
