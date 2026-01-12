import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { SidebarNav } from "@/components/admin/sidebar-nav";

export default async function DashboardLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  const supabase = await createClient();
  
  const { data: { user } } = await supabase.auth.getUser();

  if (!user) {
    redirect("/admin/login");
  }

  const { data: adminUser } = await supabase
    .from("admin_users")
    .select("*")
    .eq("auth_id", user.id)
    .single();

  if (!adminUser || !adminUser.is_active) {
    redirect("/admin/login");
  }

  return (
    <div className="flex min-h-screen bg-background">
      <SidebarNav adminUser={adminUser} />
      <main className="flex-1 overflow-auto">
        <div className="container mx-auto py-6 px-6">
          {children}
        </div>
      </main>
    </div>
  );
}
