import { BrowserRouter as Router, Routes, Route, Navigate } from "react-router";
import { AuthProvider } from "@/react-app/contexts/AuthContext";
import DashboardPage from "@/react-app/pages/Dashboard";
import CollectionsPage from "@/react-app/pages/Collections";
import InvoicesPage from "@/react-app/pages/Invoices";
import MTRsPage from "@/react-app/pages/MTRs";
import CDFsPage from "@/react-app/pages/CDFs";
import DocumentsPage from "@/react-app/pages/Documents";
import SupportPage from "@/react-app/pages/Support";
import CompanyPage from "@/react-app/pages/Company";
import CollectionTimelinePage from "@/react-app/pages/CollectionTimeline";
import LoginPage from "@/react-app/pages/Login";
import Layout from "@/react-app/components/Layout";
import ProtectedRoute from "@/react-app/components/ProtectedRoute";

export default function App() {
  return (
    <AuthProvider>
      <Router>
        <Routes>
          <Route path="/login" element={<LoginPage />} />
          
          <Route element={<ProtectedRoute><Layout /></ProtectedRoute>}>
            <Route path="/" element={<Navigate to="/dashboard" replace />} />
            <Route path="/dashboard" element={<DashboardPage />} />
            <Route path="/collections" element={<CollectionsPage />} />
            <Route path="/collections/:id/timeline" element={<CollectionTimelinePage />} />
            <Route path="/invoices" element={<InvoicesPage />} />
            <Route path="/mtrs" element={<MTRsPage />} />
            <Route path="/cdfs" element={<CDFsPage />} />
            <Route path="/documents" element={<DocumentsPage />} />
            <Route path="/support" element={<SupportPage />} />
            <Route path="/company" element={<CompanyPage />} />
          </Route>

          <Route path="*" element={<Navigate to="/login" replace />} />
        </Routes>
      </Router>
    </AuthProvider>
  );
}
