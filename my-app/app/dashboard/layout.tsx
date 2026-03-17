import Sidebar from "@/components/Sidebar";

export default function DashboardLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <div className="min-h-screen bg-gray-50">
        <div className="fixed h-full left-0 w-64 hidden md:block">
            <Sidebar/>
        </div>
        <div className="md:pl-64">
        <main className="p-8">
          {children} {/* <-- Đây là nơi Page.tsx hiện ra */}
        </main>
      </div>
    </div>
  );
}