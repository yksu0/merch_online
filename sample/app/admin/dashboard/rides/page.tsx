import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";

export default async function RidesPage() {
  const supabase = await createClient();

  const { data: rides, count } = await supabase
    .from("rides")
    .select(`
      *,
      users (first_name, last_name, email),
      riders (first_name, last_name)
    `, { count: "exact" })
    .order("created_at", { ascending: false })
    .limit(50);

  const getStatusColor = (status: string) => {
    const colors: Record<string, string> = {
      pending: "secondary",
      accepted: "default",
      arrived: "default",
      in_progress: "default",
      completed: "default",
      cancelled: "destructive",
    };
    return colors[status] || "secondary";
  };

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-3xl font-bold">Ride Management</h1>
        <p className="text-muted-foreground mt-2">
          Monitor and manage ride-hailing bookings
        </p>
      </div>

      <Card>
        <CardHeader>
          <CardTitle>Total Rides: {count || 0}</CardTitle>
        </CardHeader>
        <CardContent>
          <div className="space-y-4">
            {rides && rides.length > 0 ? (
              <div className="overflow-x-auto">
                <table className="w-full text-sm">
                  <thead className="border-b">
                    <tr className="text-left">
                      <th className="pb-2 font-medium">Ride ID</th>
                      <th className="pb-2 font-medium">Customer</th>
                      <th className="pb-2 font-medium">Rider</th>
                      <th className="pb-2 font-medium">Pickup</th>
                      <th className="pb-2 font-medium">Dropoff</th>
                      <th className="pb-2 font-medium">Status</th>
                      <th className="pb-2 font-medium">Fare</th>
                      <th className="pb-2 font-medium">Date</th>
                    </tr>
                  </thead>
                  <tbody>
                    {rides.map((ride: any) => (
                      <tr key={ride.id} className="border-b">
                        <td className="py-3 font-mono text-xs">
                          {ride.id.slice(0, 8)}...
                        </td>
                        <td className="py-3">
                          {ride.users?.first_name} {ride.users?.last_name}
                        </td>
                        <td className="py-3">
                          {ride.riders ? `${ride.riders.first_name} ${ride.riders.last_name}` : "Unassigned"}
                        </td>
                        <td className="py-3 max-w-[150px] truncate">
                          {ride.pickup_address || "N/A"}
                        </td>
                        <td className="py-3 max-w-[150px] truncate">
                          {ride.dropoff_address || "N/A"}
                        </td>
                        <td className="py-3">
                          <Badge variant={getStatusColor(ride.status) as any}>
                            {ride.status}
                          </Badge>
                        </td>
                        <td className="py-3">₱{ride.total_fare?.toFixed(2) || "0.00"}</td>
                        <td className="py-3">
                          {new Date(ride.created_at).toLocaleDateString()}
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            ) : (
              <p className="text-center text-muted-foreground py-8">
                No rides found
              </p>
            )}
          </div>
        </CardContent>
      </Card>
    </div>
  );
}
