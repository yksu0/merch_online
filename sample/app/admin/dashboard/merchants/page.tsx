import { createClient } from "@/lib/supabase/server";
import { MerchantApprovalList } from "@/components/admin/merchant-approval-list";

export default async function MerchantsPage({
  searchParams,
}: {
  searchParams: Promise<{ tab?: string }>;
}) {
  const supabase = await createClient();
  const params = await searchParams;
  const tab = params.tab || "pending";

  const { data: pendingRequests, error: pendingError } = await supabase
    .from("merchant_approval_requests")
    .select("*")
    .eq("status", "pending")
    .order("created_at", { ascending: false });

  if (pendingError) {
    console.error("Error fetching pending requests:", pendingError);
  }

  const { data: approvedRequests } = await supabase
    .from("merchant_approval_requests")
    .select(`
      *,
      admin_users!merchant_approval_requests_reviewed_by_fkey (
        first_name,
        last_name
      )
    `)
    .eq("status", "approved")
    .order("reviewed_at", { ascending: false })
    .limit(50);

  const { data: rejectedRequests } = await supabase
    .from("merchant_approval_requests")
    .select(`
      *,
      admin_users!merchant_approval_requests_reviewed_by_fkey (
        first_name,
        last_name
      )
    `)
    .eq("status", "rejected")
    .order("reviewed_at", { ascending: false })
    .limit(50);

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-3xl font-bold">Merchant Management</h1>
        <p className="text-muted-foreground mt-2">
          Review and manage merchant registration requests
        </p>
      </div>

      <MerchantApprovalList
        pendingRequests={pendingRequests || []}
        approvedRequests={approvedRequests || []}
        rejectedRequests={rejectedRequests || []}
        initialTab={tab}
      />
    </div>
  );
}
