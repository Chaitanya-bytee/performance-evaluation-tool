const express = require("express");
const cors = require("cors");
const pool = require("./db");

const app = express();

app.use(cors());
app.use(express.json());

const PORT = 3000;


// Login using database
app.post("/login", async (req, res) => {

  const { email } = req.body;

  try {

    const result = await pool.query(
      "SELECT * FROM employees WHERE LOWER(name) = LOWER($1)",
      [email]
    );


    if (result.rows.length === 0) {
      return res.status(401).json({
        message: "User not found"
      });
    }


    const user = result.rows[0];


    if (user.role === "Manager" || user.role === "Founder") {

      return res.json({
        role: "hr",
        name: user.name,
        company_id: user.company_id
      });

    }


    return res.json({
      role: "employee",
      name: user.name,
      company_id: user.company_id
    });


  } catch(error) {

    console.log(error);

    res.status(500).json({
      message: "Database error"
    });

  }

});



// HR Dashboard employees
app.get("/employees/:company_id", async (req, res) => {

  try {

    const result = await pool.query(
      `
      SELECT id, name, role
      FROM employees
      WHERE role = 'Employee'
      AND company_id = $1
      `,
      [req.params.company_id]
    );


    res.json(result.rows);


  } catch(error) {

    console.log(error);
    res.status(500).send("Database error");

  }

});



// Employee feedback
app.get("/feedback/:name", async (req, res) => {

  try {

    const result = await pool.query(
      `
      SELECT 
        e.name AS employee,
        f.month,
        p.name AS parameter,
        fi.score,
        fi.reason

      FROM employees e

      JOIN feedback f
      ON e.id = f.employee_id

      JOIN feedback_items fi
      ON f.id = fi.feedback_id

      JOIN parameters p
      ON p.id = fi.parameter_id

      WHERE LOWER(e.name) = LOWER($1)

      `,
      [req.params.name]
    );


    res.json({
      employee: req.params.name,
      month: result.rows[0]?.month || "No feedback",
      feedback: result.rows.map(row => ({
        parameter: row.parameter,
        score: row.score,
        reason: row.reason
      }))
    });


  } catch(error) {

    console.log(error);
    res.status(500).send("Database error");

  }

});



app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});