// Slip 15 Q2: StudentDB: students (MongoDB)
// Paste into the mongosh shell
use StudentDB
db.dropDatabase()

// i) Insert five documents
db.students.insertMany([
  { name: "Alice", age: 21, department: "Computer Science", grade: "A" },
  { name: "Bob", age: 22, department: "Mathematics", grade: "B" },
  { name: "Charlie", age: 20, department: "Computer Science", grade: "B+" },
  { name: "Diya", age: 23, department: "Physics", grade: "A" },
  { name: "Esha", age: 21, department: "Commerce", grade: "C" }
])

// ii) Students of Computer Science
db.students.find({ department: "Computer Science" })

// iii) Update Alice's grade to A+
db.students.updateOne({ name: "Alice" }, { $set: { grade: "A+" } })
db.students.find({ name: "Alice" })
