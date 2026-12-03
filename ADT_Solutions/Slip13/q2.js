// Slip 13 Q2: Olympic information system (MongoDB)
// Paste into the mongosh shell
use OlympicDB
db.dropDatabase()

// 1. Five documents in each collection
db.games.insertMany([
  { _id: "G1", name: "Hockey" }, { _id: "G2", name: "Athletics" }, { _id: "G3", name: "Swimming" },
  { _id: "G4", name: "Boxing" }, { _id: "G5", name: "Shooting" }
])
db.olympics.insertMany([
  { year: 2000, city: "Sydney", games: ["G1", "G2"] },
  { year: 2008, city: "Beijing", games: ["G1", "G3", "G5"] },
  { year: 2012, city: "London", games: ["G2", "G4"] },
  { year: 2015, city: "Sample City (practice data)", games: ["G1", "G2", "G3"] },
  { year: 2016, city: "Rio de Janeiro", games: ["G4", "G5"] }
])
db.countries.insertMany([
  { name: "India", participations: [{ year: 2008, games: ["G5"] }, { year: 2015, games: ["G1"] }] },
  { name: "China", participations: [{ year: 2008, games: ["G3"] }] },
  { name: "Brazil", participations: [{ year: 2015, games: ["G2"] }] },
  { name: "Australia", participations: [{ year: 2015, games: ["G3"] }] },
  { name: "Kenya", participations: [{ year: 2012, games: ["G2"] }] }
])

// 2. Olympic Games conducted in 2008
db.olympics.find({ year: 2008 })

// 3. Countries participating in 2015, ascending order
db.countries.find({ "participations.year": 2015 }, { _id: 0, name: 1 }).sort({ name: 1 })
