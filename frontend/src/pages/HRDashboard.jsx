import { useEffect, useState } from "react";

function HRDashboard() {
  const [employees, setEmployees] = useState([]);

  useEffect(() => {
    fetch(`http://localhost:3000/employees/${localStorage.getItem("company_id")}`)
      .then((response) => response.json())
      .then((data) => setEmployees(data));
  }, []);

  return (
    <div style={{ padding: "40px" }}>
      <h1>Performance Evaluation Tool</h1>

      <h2>Welcome, HR</h2>

      <h3>Ashoka Textiles</h3>

      <hr />

      <h2>Team Members</h2>

      <table border="1" cellPadding="10">
        <thead>
          <tr>
            <th>Name</th>
            <th>Status</th>
            <th>Action</th>
          </tr>
        </thead>

        <tbody>
          {employees.map((employee) => (
            <tr key={employee.id}>
              <td>{employee.name}</td>

              <td>{employee.status}</td>

              <td>
                <button>
                  {employee.status === "Pending"
                    ? "Give Feedback"
                    : "View"}
                </button>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}

export default HRDashboard;