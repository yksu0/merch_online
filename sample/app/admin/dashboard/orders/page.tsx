import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";

export default async function OrdersPage() {
  const supabase = await createClient();

  const { data: orders, count } = await supabase
    .from("orders")
    .select(`
      *,
      users (first_name, last_name, email),
      restaurants (restaurant_name),
      riders (first_name, last_name)
    `, { count: "exact" })
    .order("created_at", { ascending: false })
    .limit(50);

  const getStatusColor = (status: string) => {
    const colors: Record<string, string> = {
      pending: "secondary",
      confirmed: "default",
      preparing: "default",
      ready: "default",
      picked_up: "default",
      delivered: "default",
      cancelled: "destructive",
    };
    return colors[status] || "secondary";
  };

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-3xl font-bold">Order Management</h1>
        <p className="text-muted-foreground mt-2">
          Monitor and manage food delivery orders
        </p>
      </div>

      <Card>
        <CardHeader>
          <CardTitle>Total Orders: {count || 0}</CardTitle>
        </CardHeader>
        <CardContent>
          <div className="space-y-4">
            {orders && orders.length > 0 ? (
              <div className="overflow-x-auto">
                <table className="w-full text-sm">
                  <thead className="border-b">
                    <tr className="text-left">
                      <th className="pb-2 font-medium">Order ID</th>
                      <th className="pb-2 font-medium">Customer</th>
                      <th className="pb-2 font-medium">Restaurant</th>
                      <th className="pb-2 font-medium">Rider</th>
                      <th className="pb-2 font-medium">Status</th>
                      <th className="pb-2 font-medium">Total</th>
                      <th className="pb-2 font-medium">Date</th>
                    </tr>
                  </thead>
                  <tbody>
                    {orders.map((order: any) => (
                      <tr key={order.id} className="border-b">
                        <td className="py-3 font-mono text-xs">
                          {order.id.slice(0, 8)}...
                        </td>
                        <td className="py-3">
                          {order.users?.first_name} {order.users?.last_name}
                        </td>
                        <td className="py-3">{order.restaurants?.restaurant_name || "N/A"}</td>
                        <td className="py-3">
                          {order.riders ? `${order.riders.first_name} ${order.riders.last_name}` : "Unassigned"}
                        </td>
                        <td className="py-3">
                          <Badge variant={getStatusColor(order.status) as any}>
                            {order.status}
                          </Badge>
                        </td>
                        <td className="py-3">₱{order.total_amount?.toFixed(2) || "0.00"}</td>
                        <td className="py-3">
                          {new Date(order.created_at).toLocaleDateString()}
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            ) : (
              <p className="text-center text-muted-foreground py-8">
                No orders found
              </p>
            )}
          </div>
        </CardContent>
      </Card>
    </div>
  );
}
