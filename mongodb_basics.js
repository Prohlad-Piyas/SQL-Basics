// Q1. Check the name of the database selected in mongosh.
print("Database: " + db.getName());

// Q2. Add or reset four sample student documents using upserts.
db.lesson_students.updateOne(
    { _id: 1 },
    {
        $set: {
            name: "Asha",
            age: 20,
            city: "Dhaka",
            skills: ["Python", "SQL"],
            active: true
        }
    },
    { upsert: true }
);

db.lesson_students.updateOne(
    { _id: 2 },
    {
        $set: {
            name: "Rafi",
            age: 22,
            city: "Chattogram",
            skills: ["JavaScript", "MongoDB"],
            active: true
        }
    },
    { upsert: true }
);

db.lesson_students.updateOne(
    { _id: 3 },
    {
        $set: {
            name: "Mina",
            age: 21,
            city: "Dhaka",
            skills: ["Python", "MongoDB"],
            active: true
        }
    },
    { upsert: true }
);

db.lesson_students.updateOne(
    { _id: 4 },
    {
        $set: {
            name: "Tariq",
            age: 19,
            city: "Khulna",
            skills: ["HTML", "CSS"],
            active: true
        }
    },
    { upsert: true }
);

// Q3. Find and display every student document.
printjson(db.lesson_students.find().toArray());

// Q4. Find students who are at least 21 years old.
printjson(db.lesson_students.find({ age: { $gte: 21 } }).toArray());

// Q5. Return only student names and cities.
printjson(
    db.lesson_students.find(
        {},
        { _id: 0, name: 1, city: 1 }
    ).toArray()
);

// Q6. Find students in Dhaka or students younger than 20.
printjson(
    db.lesson_students.find({
        $or: [
            { city: "Dhaka" },
            { age: { $lt: 20 } }
        ]
    }).toArray()
);

// Q7. Find students who have Python in their skills array.
printjson(db.lesson_students.find({ skills: "Python" }).toArray());

// Q8. Sort students by age from oldest to youngest and return the first three.
printjson(
    db.lesson_students.find()
        .sort({ age: -1 })
        .limit(3)
        .toArray()
);

// Q9. Update one student's city and increase their age.
db.lesson_students.updateOne(
    { _id: 1 },
    { $set: { city: "Sylhet" }, $inc: { age: 1 } }
);
printjson(db.lesson_students.findOne({ _id: 1 }));

// Q10. Mark students aged 21 or older as experienced.
db.lesson_students.updateMany(
    { age: { $gte: 21 } },
    { $set: { level: "experienced" } }
);
printjson(db.lesson_students.find({}, { name: 1, level: 1 }).toArray());

// Q11. Count the students in the collection.
print("Student count: " + db.lesson_students.countDocuments());

// Q12. List the different cities in the collection.
printjson(db.lesson_students.distinct("city"));

// Q13. Group students by city and count how many are in each city.
printjson(
    db.lesson_students.aggregate([
        {
            $group: {
                _id: "$city",
                student_count: { $sum: 1 },
                average_age: { $avg: "$age" }
            }
        },
        { $sort: { _id: 1 } }
    ]).toArray()
);

// Q14. Find students who know Python and show their names in uppercase.
printjson(
    db.lesson_students.aggregate([
        { $match: { skills: "Python" } },
        {
            $project: {
                _id: 0,
                name: { $toUpper: "$name" },
                city: 1
            }
        }
    ]).toArray()
);

// Q15. Create an ascending index on student names.
printjson(db.lesson_students.createIndex({ name: 1 }));

// Q16. Delete the sample student with ID 4 and show the delete result.
printjson(db.lesson_students.deleteOne({ _id: 4 }));
