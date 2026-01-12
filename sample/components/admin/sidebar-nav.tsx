"use client";

import { useState } from "react";
import Link from "next/link";
import { usePathname, useRouter } from "next/navigation";
import Image from "next/image";
import { createClient } from "@/lib/supabase/client";
import { Button } from "@/components/ui/button";
import {
  LayoutDashboard,
  Store,
  Bike,
  Users,
  Package,
  Car,
  ChevronLeft,
  ChevronRight,
  LogOut,
  User,
} from "lucide-react";
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuLabel,
  DropdownMenuSeparator,
  DropdownMenuTrigger,
} from "@/components/ui/dropdown-menu";

interface SidebarNavProps {
  adminUser: {
    first_name: string;
    last_name: string;
    email: string;
    role: string;
  };
}

export function SidebarNav({ adminUser }: SidebarNavProps) {
  const [collapsed, setCollapsed] = useState(false);
  const pathname = usePathname();
  const router = useRouter();
  const supabase = createClient();
  const [isLoggingOut, setIsLoggingOut] = useState(false);

  const handleLogout = async () => {
    setIsLoggingOut(true);
    await supabase.auth.signOut();
    router.push("/admin/login");
    router.refresh();
  };

  const navItems = [
    { href: "/admin/dashboard", label: "Overview", icon: LayoutDashboard },
    { href: "/admin/dashboard/merchants", label: "Merchants", icon: Store },
    { href: "/admin/dashboard/riders", label: "Riders", icon: Bike },
    { href: "/admin/dashboard/customers", label: "Customers", icon: Users },
    { href: "/admin/dashboard/orders", label: "Orders", icon: Package },
    { href: "/admin/dashboard/rides", label: "Rides", icon: Car },
  ];

  return (
    <div
      className={`${
        collapsed ? "w-16" : "w-64"
      } border-r bg-card transition-all duration-300 flex flex-col h-screen sticky top-0`}
    >
      <div className="p-4 border-b flex items-center justify-between">
        {!collapsed && (
          <Link href="/admin/dashboard" className="flex items-center gap-2">
            <Image
              src="/logo.png"
              alt="GoTawi Logo"
              width={32}
              height={32}
              className="object-contain"
              style={{ height: 'auto' }}
            />
            <span className="font-bold text-sm">GoTawee Admin</span>
          </Link>
        )}
        {collapsed && (
          <Link href="/admin/dashboard" className="flex items-center justify-center w-full">
            <Image
              src="/logo.png"
              alt="GoTawi Logo"
              width={32}
              height={32}
              className="object-contain"
              style={{ height: 'auto' }}
            />
          </Link>
        )}
      </div>

      <Button
        variant="ghost"
        size="sm"
        className="absolute -right-3 top-20 h-6 w-6 rounded-full border bg-background p-0 z-10"
        onClick={() => setCollapsed(!collapsed)}
      >
        {collapsed ? (
          <ChevronRight className="h-4 w-4" />
        ) : (
          <ChevronLeft className="h-4 w-4" />
        )}
      </Button>

      <nav className="flex-1 p-3 space-y-2">
        {navItems.map((item) => {
          const Icon = item.icon;
          const isActive = pathname === item.href;
          
          return (
            <Link key={item.href} href={item.href}>
              <Button
                variant={isActive ? "default" : "ghost"}
                className={`w-full h-10 ${
                  collapsed ? "justify-center px-2" : "justify-start px-3"
                }`}
              >
                <Icon className={`h-5 w-5 ${!collapsed && "mr-3"}`} />
                {!collapsed && <span className="text-sm">{item.label}</span>}
              </Button>
            </Link>
          );
        })}
      </nav>

      <div className="p-3 border-t">
        <DropdownMenu>
          <DropdownMenuTrigger asChild>
            <Button
              variant="ghost"
              className={`w-full h-12 ${
                collapsed ? "justify-center px-2" : "justify-start px-3"
              }`}
            >
              <div className={`w-9 h-9 rounded-full bg-primary/10 flex items-center justify-center text-primary font-semibold text-sm ${!collapsed && "mr-3"}`}>
                {adminUser.first_name[0]}{adminUser.last_name[0]}
              </div>
              {!collapsed && (
                <div className="flex-1 text-left overflow-hidden">
                  <div className="text-sm font-medium truncate">
                    {adminUser.first_name} {adminUser.last_name}
                  </div>
                  <div className="text-xs text-muted-foreground capitalize truncate">
                    {adminUser.role.replace('_', ' ')}
                  </div>
                </div>
              )}
            </Button>
          </DropdownMenuTrigger>
          <DropdownMenuContent align="end" className="w-56">
            <DropdownMenuLabel>My Account</DropdownMenuLabel>
            <DropdownMenuSeparator />
            <DropdownMenuItem disabled>
              <User className="mr-2 h-4 w-4" />
              {adminUser.email}
            </DropdownMenuItem>
            <DropdownMenuSeparator />
            <DropdownMenuItem
              onClick={handleLogout}
              disabled={isLoggingOut}
              className="text-red-600 focus:text-red-600"
            >
              <LogOut className="mr-2 h-4 w-4" />
              {isLoggingOut ? "Logging out..." : "Logout"}
            </DropdownMenuItem>
          </DropdownMenuContent>
        </DropdownMenu>
      </div>
    </div>
  );
}
