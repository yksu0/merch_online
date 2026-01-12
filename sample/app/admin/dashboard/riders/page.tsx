import { createClient } from "@/lib/supabase/server";
import { RiderApprovalList } from "@/components/admin/rider-approval-list";

export default async function RidersPage({
  searchParams,
}: {
  searchParams: Promise<{ tab?: string }>;
}) {
  const supabase = await createClient();
  const params = await searchParams;
  const tab = params.tab || "pending";

  const { data: pendingRequests } = await supabase
    .from("rider_approval_requests")
    .select(`
      *,
      riders (
        id,
        email,
        first_name,
        last_name,
        phone_number,
        vehicle_type,
        vehicle_plate_number,
        license_number,
        profile_image_url,
        current_status,
        is_verified,
        is_active,
        created_at
      )
    `)
    .eq("status", "pending")
    .order("created_at", { ascending: false });

  const { data: approvedRequests } = await supabase
    .from("rider_approval_requests")
    .select(`
      *,
      riders (
        id,
        email,
        first_name,
        last_name,
        phone_number,
        vehicle_type,
        vehicle_plate_number,
        license_number,
        profile_image_url,
        current_status,
        is_verified,
        is_active,
        created_at
      ),
      admin_users!rider_approval_requests_reviewed_by_fkey (
        first_name,
        last_name
      )
    `)
    .eq("status", "approved")
    .order("reviewed_at", { ascending: false })
    .limit(50);

  const { data: rejectedRequests } = await supabase
    .from("rider_approval_requests")
    .select(`
      *,
      riders (
        id,
        email,
        first_name,
        last_name,
        phone_number,
        vehicle_type,
        vehicle_plate_number,
        license_number,
        profile_image_url,
        current_status,
        is_verified,
        is_active,
        created_at
      ),
      admin_users!rider_approval_requests_reviewed_by_fkey (
        first_name,
        last_name
      )
    `)
    .eq("status", "rejected")
    .order("reviewed_at", { ascending: false })
    .limit(50);

  const { data: riderDocuments } = await supabase
    .from("rider_documents")
    .select("*")
    .in("rider_id", pendingRequests?.map(r => r.riders?.id).filter(Boolean) || []);

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-3xl font-bold">Rider Management</h1>
        <p className="text-muted-foreground mt-2">
          Review and manage rider registration requests
        </p>
      </div>

      <RiderApprovalList
        pendingRequests={pendingRequests || []}
        approvedRequests={approvedRequests || []}
        rejectedRequests={rejectedRequests || []}
        riderDocuments={riderDocuments || []}
        initialTab={tab}
      />
    </div>
  );
}
