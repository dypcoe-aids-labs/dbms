// PR8 - MongoDB Queries using CRUD operations, SAVE method and logical operators
// Run in mongosh:  mongosh < pr8_mongodb_crud.js   (or paste the queries one by one)

// 1. Create database DYPCOE
use DYPCOE

// 2. Create collections Teachers and Students
db.createCollection("Teachers")
db.createCollection("Students")

db.Teachers.insertMany([
  { Tname: "praveen", dno: 1, dname: "COMP",  experience: 5,  salary: 15000, date_of_joining: new Date("2019-07-01") },
  { Tname: "sneha",   dno: 2, dname: "IT",    experience: 3,  salary: 9000,  date_of_joining: new Date("2021-06-15") },
  { Tname: "rahul",   dno: 3, dname: "E&TC",  experience: 8,  salary: 20000, date_of_joining: new Date("2016-01-10") },
  { Tname: "pooja",   dno: 1, dname: "COMP",  experience: 2,  salary: 8000,  date_of_joining: new Date("2022-08-01") },
  { Tname: "amit",    dno: 2, dname: "IT",    experience: 6,  salary: 12000, date_of_joining: new Date("2018-03-20") },
  { Tname: "kiran",   dno: 4, dname: "MECH",  experience: 10, salary: 25000, date_of_joining: new Date("2014-11-05") }
])

db.Students.insertMany([
  { Sname: "xyz",     roll_no: 1, class: "TE" },
  { Sname: "atharva", roll_no: 2, class: "TE" },
  { Sname: "mohak",   roll_no: 3, class: "TE" }
])

// 3. Information about all teachers
db.Teachers.find()

// 4. Teachers of computer department
db.Teachers.find({ dname: "COMP" })

// 5. Teachers of computer, IT and E&TC department
db.Teachers.find({ dname: { $in: ["COMP", "IT", "E&TC"] } })

// 6. Teachers of computer, IT and E&TC department having salary >= 10000
db.Teachers.find({ $and: [ { dname: { $in: ["COMP", "IT", "E&TC"] } }, { salary: { $gte: 10000 } } ] })

// 7. Student information having roll_no = 2 or Sname = xyz
db.Students.find({ $or: [ { roll_no: 2 }, { Sname: "xyz" } ] })

// 8. Update experience of teacher praveen to 10 years; insert as new entry if not available
db.Teachers.updateOne({ Tname: "praveen" }, { $set: { experience: 10 } }, { upsert: true })

// 9. Change department of all teachers working in IT to COMP
db.Teachers.updateMany({ dname: "IT" }, { $set: { dname: "COMP" } })

// 10. Teachers name and their experience
db.Teachers.find({}, { Tname: 1, experience: 1, _id: 0 })

// 11. Using save() insert one entry in Department collection
//     (save() works in the old mongo shell; in new mongosh use insertOne)
db.Department.save({ _id: 1, dno: 1, dname: "COMP" })
// mongosh: db.Department.insertOne({ _id: 1, dno: 1, dname: "COMP" })

// 12. Using save() change the dept of teacher praveen to IT
//     save() with an existing _id replaces that document
var t = db.Teachers.findOne({ Tname: "praveen" })
t.dname = "IT"
db.Teachers.save(t)
// mongosh: db.Teachers.replaceOne({ _id: t._id }, t)

// 13. Delete all documents from Teachers having IT dept
db.Teachers.deleteMany({ dname: "IT" })

// 14. First 3 documents of Teachers in ascending order, with pretty()
db.Teachers.find().sort({ Tname: 1 }).limit(3).pretty()

// Logical operators
db.Teachers.find({ salary: { $not: { $gt: 15000 } } })
db.Teachers.find({ $nor: [ { dname: "COMP" }, { salary: { $lt: 10000 } } ] })
