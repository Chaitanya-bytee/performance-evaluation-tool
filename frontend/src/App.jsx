import { BrowserRouter, Routes, Route } from "react-router-dom";

import Login from "./pages/Login";
import HRDashboard from "./pages/HRDashboard";
import EmployeeDashboard from "./pages/EmployeeDashboard";

function App() {
  return (
    <BrowserRouter>
      <Routes>

        <Route path="/" element={<Login />} />

        <Route path="/hr" element={<HRDashboard />} />

        <Route path="/employee" element={<EmployeeDashboard />} />

      </Routes>
    </BrowserRouter>
  );
}

export default App;