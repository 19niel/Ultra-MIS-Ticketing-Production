import { BrowserRouter, Routes, Route } from "react-router-dom";
import LoginPage from "./pages/LoginPage";
import RegisterPage from "./pages/RegisterPage";
import ForgotPasswordPage from "./pages/ForgotPasswordPage";
import ProtectedRoute from "./utils/ProtectedRoute";
import { Toaster } from 'sonner';
// Admin
import AdminLayout from "./pages/admin/AdminLayout";
import AdminDashboard from "./pages/admin/dashboard/Dashboard";
import AdminTickets from "./pages/admin/tickets/Tickets"
import AdminNewTickets from "./pages/admin/tickets_new/NewTickets"
import AdminProfile from "./pages/admin/profile/Profile"
import AdminNotifications from "./pages/admin/notifications/Notifications"
import AdminSettings from "./pages/admin/settings/Settings"
import AdminUsers from "./pages/admin/users/Users"
import AdminReports from "./pages/admin/reports/Reports"
import AdminKnowledgeBase from "./pages/admin/knowledge_base/KnowledgeBaseManagement"
import AdminCustomize from "./pages/admin/customize/Customize"

// Employee
import EmployeeLayout from "./pages/employee/EmployeeLayout";
import EmployeeDashboard from "./pages/employee/dashboard/Dashboard";
import EmployeeTickets from "./pages/employee/mytickets/Tickets";
import EmployeeNewTickets from "./pages/employee/newtickets/NewTickets";
import EmployeeSettings from "./pages/employee/settings/Settings"
import EmployeeProfile from "./pages/employee/profile/Profile"
import EmployeeKB from "./pages/employee/knowledge_base/KnowledgeBase"

// Tech Support
import TechSupportLayout from "./pages/techsupport/TechSupportLayout";
import TechSupportDashboard from "./pages/techsupport/dashboard/Dashboard";

export default function App() {
  return (
    <BrowserRouter basename="/mis-ticketing">

      <Toaster
        position="top-right"
        expand={true}
        visibleToasts={4}
        duration={4000}
        closeButton
        toastOptions={{
          classNames: {
            title: "font-semibold text-slate-800 text-sm",
            description: "text-slate-500 text-xs mt-0.5",
          },
        }}
      />
      <Routes>
        {/* Public */}
        <Route path="/" element={<LoginPage />} />
        <Route path="/register" element={<RegisterPage />} />
        <Route path="/forgot-password" element={<ForgotPasswordPage />} />


        {/* ADMIN (role_id = 1) */}
        <Route
          path="/admin"
          element={
            <ProtectedRoute allowedRoles={[1, 2]}>
              <AdminLayout />
            </ProtectedRoute>
          }
        >
          <Route index element={<AdminDashboard />} />
          <Route path="tickets" index element={<AdminTickets />} />
          <Route path="new" index element={<AdminNewTickets />} />
          <Route path="profile" index element={<AdminProfile />} />
          <Route path="notifications" index element={<AdminNotifications />} />
          <Route path="settings" index element={<AdminSettings />} />
          <Route path="users" index element={<AdminUsers />} />
          <Route path="reports" index element={<AdminReports />} />
          <Route path="kb" index element={<AdminKnowledgeBase />} />
          <Route path="customize" element={<AdminCustomize />} />
        </Route>





        {/* EMPLOYEE (role_id = 3) */}
        <Route
          path="/employee"
          element={
            <ProtectedRoute allowedRoles={[3]}>
              <EmployeeLayout />
            </ProtectedRoute>
          }
        >
          <Route index element={<EmployeeDashboard />} />
          <Route path="mytickets" element={<EmployeeTickets />} />
          <Route path="newtickets" element={<EmployeeNewTickets />} />
          <Route path="settings" element={<EmployeeSettings />} />
          <Route path="profile" element={<EmployeeProfile />} />
          <Route path="kb" element={<EmployeeKB />} />


        </Route>


      </Routes>
    </BrowserRouter>
  );
}
