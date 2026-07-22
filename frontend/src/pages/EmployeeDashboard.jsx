import { useEffect, useState } from "react";

function EmployeeDashboard() {
  const [feedbackData, setFeedbackData] = useState(null);

  useEffect(() => {
   fetch(`http://localhost:3000/feedback/${localStorage.getItem("userName")}`)
      .then((response) => response.json())
      .then((data) => setFeedbackData(data));
  }, []);

  if (!feedbackData) {
    return <h2>Loading...</h2>;
  }

  return (
    <div style={{ padding: "40px" }}>
      <h1>Performance Evaluation Tool</h1>

      <h2>Welcome, {feedbackData.employee}</h2>

      <h3>Feedback - {feedbackData.month}</h3>

      <hr />

      <table border="1" cellPadding="10">
        <thead>
          <tr>
            <th>Parameter</th>
            <th>Score</th>
            <th>Reason</th>
          </tr>
        </thead>

        <tbody>
          {feedbackData.feedback.map((item, index) => (
            <tr key={index}>
              <td>{item.parameter}</td>
              <td>{item.score}/5</td>
              <td>{item.reason}</td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}

export default EmployeeDashboard;