import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import Link from "next/link";
import { Button } from "@/components/ui/button";
import { Badge } from "@/components/ui/badge";
import { Store, Bike, Users, Package, Car, AlertCircle, TrendingUp, Activity, Clock, CheckCircle2 } from "lucide-react";

export default async function DashboardPage() {
  const supabase = await createClient();

  const [
    { count: pendingMerchants },
    { count: pendingRiders },
    { count: totalMerchants },
    { count: totalRiders },
    { count: totalCustomers },
    { count: activeOrders },
    { count: activeRides },
  ] = await Promise.all([
    supabase.from("merchant_approval_requests").select("*", { count: "exact", head: true }).eq("status", "pending"),
    supabase.from("rider_approval_requests").select("*", { count: "exact", head: true }).eq("status", "pending"),
    supabase.from("restaurants").select("*", { count: "exact", head: true }).eq("is_verified", true),
    supabase.from("riders").select("*", { count: "exact", head: true }).eq("is_verified", true),
    supabase.from("users").select("*", { count: "exact", head: true }),
    supabase.from("orders").select("*", { count: "exact", head: true }).in("status", ["pending", "confirmed", "preparing", "ready", "picked_up"]),
    supabase.from("rides").select("*", { count: "exact", head: true }).in("status", ["pending", "accepted", "arrived", "in_progress"]),
  ]);

  const stats = [
    {
      title: "Pending Merchant Approvals",
      value: pendingMerchants || 0,
      description: "Awaiting review",
      icon: AlertCircle,
      href: "/admin/dashboard/merchants?tab=pending",
      urgent: (pendingMerchants || 0) > 0,
    },
    {
      title: "Pending Rider Approvals",
      value: pendingRiders || 0,
      description: "Awaiting review",
      icon: AlertCircle,
      href: "/admin/dashboard/riders?tab=pending",
      urgent: (pendingRiders || 0) > 0,
    },
    {
      title: "Active Merchants",
      value: totalMerchants || 0,
      description: "Verified restaurants",
      icon: Store,
      href: "/admin/dashboard/merchants",
    },
    {
      title: "Active Riders",
      value: totalRiders || 0,
      description: "Verified riders",
      icon: Bike,
      href: "/admin/dashboard/riders",
    },
    {
      title: "Total Customers",
      value: totalCustomers || 0,
      description: "Registered users",
      icon: Users,
      href: "/admin/dashboard/customers",
    },
    {
      title: "Active Orders",
      value: activeOrders || 0,
      description: "In progress",
      icon: Package,
      href: "/admin/dashboard/orders",
    },
    {
      title: "Active Rides",
      value: activeRides || 0,
      description: "In progress",
      icon: Car,
      href: "/admin/dashboard/rides",
    },
  ];

  const totalPending = (pendingMerchants || 0) + (pendingRiders || 0);
  const totalActive = (activeOrders || 0) + (activeRides || 0);

  return (
    <div className="space-y-8">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-3xl font-bold tracking-tight">Dashboard Overview</h1>
          <p className="text-muted-foreground mt-2 flex items-center gap-2">
            <Activity className="h-4 w-4" />
            Real-time platform monitoring and management
          </p>
        </div>
        <div className="flex items-center gap-3">
          {totalPending > 0 && (
            <Badge variant="destructive" className="px-3 py-1 text-sm">
              {totalPending} Pending
            </Badge>
          )}
          {totalActive > 0 && (
            <Badge variant="default" className="px-3 py-1 text-sm">
              {totalActive} Active
            </Badge>
          )}
        </div>
      </div>

      {totalPending > 0 && (
        <Card className="border-orange-200 bg-gradient-to-br from-orange-50 to-orange-100/50 dark:border-orange-900 dark:from-orange-950/20 dark:to-orange-900/10">
          <CardHeader>
            <div className="flex items-start justify-between">
              <div className="flex items-center gap-3">
                <div className="p-2 bg-orange-100 dark:bg-orange-900/30 rounded-lg">
                  <AlertCircle className="h-6 w-6 text-orange-600 dark:text-orange-400" />
                </div>
                <div>
                  <CardTitle className="text-orange-900 dark:text-orange-100 text-xl">
                    Action Required
                  </CardTitle>
                  <CardDescription className="text-orange-700 dark:text-orange-300 mt-1">
                    {totalPending} approval request{totalPending !== 1 ? 's' : ''} awaiting your review
                  </CardDescription>
                </div>
              </div>
              <Badge variant="outline" className="border-orange-300 text-orange-700 dark:border-orange-700 dark:text-orange-300">
                <Clock className="h-3 w-3 mr-1" />
                Urgent
              </Badge>
            </div>
          </CardHeader>
          <CardContent className="flex flex-wrap gap-3">
            {(pendingMerchants || 0) > 0 && (
              <Link href="/admin/dashboard/merchants?tab=pending">
                <Button size="lg" className="gap-2">
                  <Store className="h-4 w-4" />
                  Review {pendingMerchants} Merchant{pendingMerchants !== 1 ? 's' : ''}
                </Button>
              </Link>
            )}
            {(pendingRiders || 0) > 0 && (
              <Link href="/admin/dashboard/riders?tab=pending">
                <Button size="lg" className="gap-2">
                  <Bike className="h-4 w-4" />
                  Review {pendingRiders} Rider{pendingRiders !== 1 ? 's' : ''}
                </Button>
              </Link>
            )}
          </CardContent>
        </Card>
      )}

      <div>
        <div className="flex items-center justify-between mb-4">
          <h2 className="text-lg font-semibold">Platform Statistics</h2>
          <Button variant="outline" size="sm" className="gap-2" asChild>
            <Link href="/admin/dashboard/merchants">
              <TrendingUp className="h-4 w-4" />
              View All
            </Link>
          </Button>
        </div>
        <div className="grid gap-4 md:grid-cols-2 lg:grid-cols-4">
          {stats.map((stat) => {
            const Icon = stat.icon;
            const isUrgent = stat.urgent;
            const isActive = stat.value > 0;
            
            return (
              <Link key={stat.title} href={stat.href}>
                <Card className={`group hover:shadow-xl hover:scale-[1.02] transition-all duration-200 cursor-pointer h-full ${
                  isUrgent 
                    ? 'border-orange-300 dark:border-orange-800 bg-gradient-to-br from-orange-50/50 to-transparent dark:from-orange-950/20' 
                    : 'hover:border-primary/50'
                }`}>
                  <CardHeader className="flex flex-row items-center justify-between space-y-0 pb-3">
                    <div className="space-y-1">
                      <CardTitle className="text-sm font-medium text-muted-foreground group-hover:text-foreground transition-colors">
                        {stat.title}
                      </CardTitle>
                    </div>
                    <div className={`p-2.5 rounded-lg transition-colors ${
                      isUrgent 
                        ? 'bg-orange-100 dark:bg-orange-900/30' 
                        : 'bg-primary/10 group-hover:bg-primary/20'
                    }`}>
                      <Icon className={`h-5 w-5 ${
                        isUrgent 
                          ? 'text-orange-600 dark:text-orange-400' 
                          : 'text-primary'
                      }`} />
                    </div>
                  </CardHeader>
                  <CardContent>
                    <div className="flex items-baseline gap-2">
                      <div className={`text-3xl font-bold tracking-tight ${
                        isUrgent ? 'text-orange-600 dark:text-orange-400' : ''
                      }`}>
                        {stat.value}
                      </div>
                      {isActive && !isUrgent && (
                        <Badge variant="secondary" className="text-xs">
                          <CheckCircle2 className="h-3 w-3 mr-1" />
                          Active
                        </Badge>
                      )}
                    </div>
                    <p className="text-xs text-muted-foreground mt-2 flex items-center gap-1">
                      {stat.description}
                    </p>
                  </CardContent>
                </Card>
              </Link>
            );
          })}
        </div>
      </div>
    </div>
  );
}
