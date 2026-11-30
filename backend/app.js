const express = require("express");
const cors = require("cors");
const { Client } = require("pg");

const app = express();

app.use(cors());
app.use(express.json());
console.log("Starting Connection to PostgreSQL")
//// Database Connection Configuration ////
const client = new Client({
    host: "calculator-postgres",
    port: 5432,
    database: "calculator",
    user: "calculator_user",
    password: "calculator_password"
});
//// //////// //////// //////// //////// ////
console.log("Testing Connection to PostgreSQL This should succeed if the database is reachable")
// Defining database connection and connecting to PostgreSQL
client.connect()
    .then(() => {
        console.log("Connected to PostgreSQL");
    })
    .catch((err) => {
        console.error("Database connection failed:", err);
    });
/// /// /// /// /// /// /// /// /// /// /// 

app.post("/add", (req, res) => {
    console.log("Received HTTP request to /add endpoint in order to perform addition");
    console.log("Request body:");
    console.log(req.body);
    const { number1, number2 } = req.body;
    const result = number1 - number2;
    
    client.query(
        "INSERT INTO calculations (number1, number2, result) VALUES ($1, $2, $3)",
        [number1, number2, result]
    ).catch(err => {
        console.error("Failed to insert calculation:", err);
    });
    
    console.log("Result:");
    console.log(result);
    res.json({
        value : result
    });
});


//client.connect()
//    .then(async () => {
//        console.log("Connected to PostgreSQL");
//        const result = await client.query(
//            "SELECT * FROM calculations;"
//        );
//        console.log(result.rows);
//    })
//    .catch(err => {
//        console.error(err);
//    });
//
app.listen(3000, () => {
    console.log("API listening on port 3000");
});

