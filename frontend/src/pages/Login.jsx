import { useState } from "react";
import { useNavigate } from "react-router-dom";

function Login() {
  const navigate = useNavigate();

  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");

  const handleLogin = async () => {
    try {
      const response = await fetch("http://localhost:3000/login", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          email,
          password,
        }),
      });

    const data = await response.json();

console.log(data);

// Save logged-in user information
localStorage.setItem("userName", data.name);
localStorage.setItem("company_id", data.company_id);
localStorage.setItem("role", data.role);

if (data.role === "hr") {
  navigate("/hr");
} else {
  navigate("/employee");
}
    } catch (error) {
      console.error("Login failed:", error);
      alert("Could not connect to the backend.");
    }
  };

  return (
    <div>
      <h1>Performance Evaluation Tool</h1>

      <input
        type="email"
        placeholder="Email"
        value={email}
        onChange={(e) => setEmail(e.target.value)}
      />

      <br />
      <br />

      <input
        type="password"
        placeholder="Password"
        value={password}
        onChange={(e) => setPassword(e.target.value)}
      />

      <br />
      <br />

      <button onClick={handleLogin}>
        Login
      </button>
    </div>
  );
}

export default Login;