import { useAuthStore } from "@/stores/authStore";
import { Sidebar } from "@/components/layout/Sidebar";
import { Topbar } from "@/components/layout/Topbar";
import { AppShell } from "@/components/layout/AppShell";
import { LoginPage } from "@/components/LoginPage";
import { WorkOrdersPage } from "@/components/workorders/WorkOrdersPage";
import { WorkOrderDetailPage } from "@/components/workorders/WorkOrderDetailPage";
import { ReportsPage } from "@/components/reports/ReportsPage";

function PageRouter() {
  const { currentPage } = useAuthStore();

  switch (currentPage) {
    case "workorders":
      return <WorkOrdersPage />;
    case "wodetail":
      return <WorkOrderDetailPage />;
    case "reports":
      return <ReportsPage />;
    default:
      return <WorkOrdersPage />;
  }
}

export default function App() {
  const { currentRole } = useAuthStore();

  if (!currentRole) {
    return (
      <div className="flex min-h-screen items-center justify-center bg-oz-bg px-4">
      <div className="w-full ">
        <LoginPage />
      </div>
    </div>
    );
  }

  return (
    <div className="flex h-screen min-h-screen bg-oz-bg">
      <Sidebar />
      <div className="flex min-w-0 flex-1 flex-col">
        <Topbar />
        <AppShell>
          <div className="h-full overflow-y-auto p-8">
            <PageRouter />
          </div>
        </AppShell>
      </div>
    </div>
  );
}
