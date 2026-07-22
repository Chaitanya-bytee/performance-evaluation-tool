const express = require("express");

const app = express();

const PORT = 3000;

app.get("/",(req,res) => {
    res.send("Performance Evaluation Tool Backend Is Running");
});

app.listen(PORT, ()=>{
    console.log("Server is running on https://localhost:"+PORT);
});
