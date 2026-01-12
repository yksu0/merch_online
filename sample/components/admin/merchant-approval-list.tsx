"use client";

import { useState } from "react";
import { useRouter } from "next/navigation";
import { createClient } from "@/lib/supabase/client";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";
import { Badge } from "@/components/ui/badge";
import { Alert, AlertDescription } from "@/components/ui/alert";
import { Store, MapPin, Phone, Mail, FileText, Calendar, User, CheckCircle2, XCircle, Clock, AlertCircle as AlertIcon } from "lucide-react";
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog";
import { Label } from "@/components/ui/label";
import { Textarea } from "@/components/ui/textarea";

interface MerchantApprovalListProps {
  pendingRequests: any[];
  approvedRequests: any[];
  rejectedRequests: any[];
  initialTab: string;
}

export function MerchantApprovalList({
  pendingRequests,
  approvedRequests,
  rejectedRequests,
  initialTab,
}: MerchantApprovalListProps) {
  const [selectedRequest, setSelectedRequest] = useState<any>(null);
  const [isApproving, setIsApproving] = useState(false);
  const [isRejecting, setIsRejecting] = useState(false);
  const [rejectionReason, setRejectionReason] = useState("");
  const [adminNotes, setAdminNotes] = useState("");
  const [showRejectDialog, setShowRejectDialog] = useState(false);
  const router = useRouter();
  const supabase = createClient();

  const handleApprove = async (requestId: string, requestData: any) => {
    setIsApproving(true);
    try {
      // Call server-side API route to approve merchant
      const response = await fetch('/api/admin/approve-merchant', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          requestId,
          adminNotes,
        }),
      });

      const result = await response.json();

      if (!response.ok) {
        throw new Error(result.error || 'Failed to approve merchant');
      }

      router.refresh();
      setSelectedRequest(null);
      setAdminNotes("");
      alert('Merchant approved successfully! Account has been created.');
    } catch (error) {
      console.error("Error approving merchant:", error);
      alert(`Failed to approve merchant: ${error instanceof Error ? error.message : 'Unknown error'}`);
    } finally {
      setIsApproving(false);
    }
  };

  const handleReject = async (requestId: string) => {
    if (!rejectionReason.trim()) {
      alert("Please provide a rejection reason");
      return;
    }

    setIsRejecting(true);
    try {
      const { data: { user } } = await supabase.auth.getUser();
      const { data: adminUser } = await supabase
        .from("admin_users")
        .select("id")
        .eq("auth_id", user?.id)
        .single();

      await supabase
        .from("merchant_approval_requests")
        .update({
          status: "rejected",
          reviewed_by: adminUser?.id,
          reviewed_at: new Date().toISOString(),
          rejection_reason: rejectionReason,
          admin_notes: adminNotes || null,
        })
        .eq("id", requestId);

      await supabase.from("admin_activity_log").insert({
        admin_id: adminUser?.id,
        action: "rejected_merchant",
        resource_type: "merchant_approval_request",
        resource_id: requestId,
        details: { reason: rejectionReason, notes: adminNotes },
      });

      router.refresh();
      setShowRejectDialog(false);
      setSelectedRequest(null);
      setRejectionReason("");
      setAdminNotes("");
    } catch (error) {
      console.error("Error rejecting merchant:", error);
    } finally {
      setIsRejecting(false);
    }
  };

  const renderRequestCard = (request: any, showActions = true) => {
    const data = request.submitted_data || {};
    const merchant = request.merchant_users;
    const restaurant = request.restaurants;

    return (
      <Card key={request.id} className="mb-4">
        <CardHeader>
          <div className="flex items-start justify-between">
            <div>
              <CardTitle className="text-xl">
                {data.restaurant_name || restaurant?.restaurant_name || "N/A"}
              </CardTitle>
              <CardDescription>
                {data.first_name || merchant?.first_name} {data.last_name || merchant?.last_name} • {data.email || merchant?.email}
              </CardDescription>
            </div>
            <Badge variant={
              request.status === "approved" ? "default" :
              request.status === "rejected" ? "destructive" :
              "secondary"
            }>
              {request.status}
            </Badge>
          </div>
        </CardHeader>
        <CardContent className="space-y-4">
          <div className="grid grid-cols-2 gap-4 text-sm">
            <div>
              <p className="font-medium">Business Name</p>
              <p className="text-muted-foreground">{data.business_name || restaurant?.business_name || "N/A"}</p>
            </div>
            <div>
              <p className="font-medium">Phone</p>
              <p className="text-muted-foreground">{data.phone || restaurant?.phone || "N/A"}</p>
            </div>
            <div>
              <p className="font-medium">Email</p>
              <p className="text-muted-foreground">{data.email || restaurant?.email || "N/A"}</p>
            </div>
            <div>
              <p className="font-medium">TIN</p>
              <p className="text-muted-foreground">{data.tin || restaurant?.tin || "N/A"}</p>
            </div>
            <div className="col-span-2">
              <p className="font-medium">Address</p>
              <p className="text-muted-foreground">{data.address || restaurant?.address || "N/A"}</p>
            </div>
            <div>
              <p className="font-medium">Request Type</p>
              <p className="text-muted-foreground capitalize">{request.request_type?.replace('_', ' ')}</p>
            </div>
            <div>
              <p className="font-medium">Submitted</p>
              <p className="text-muted-foreground">
                {new Date(request.created_at).toLocaleDateString()}
              </p>
            </div>
          </div>

          {request.rejection_reason && (
            <Alert variant="destructive">
              <AlertDescription>
                <strong>Rejection Reason:</strong> {request.rejection_reason}
              </AlertDescription>
            </Alert>
          )}

          {request.admin_notes && (
            <Alert>
              <AlertDescription>
                <strong>Admin Notes:</strong> {request.admin_notes}
              </AlertDescription>
            </Alert>
          )}

          {request.reviewed_at && request.admin_users && (
            <p className="text-sm text-muted-foreground">
              Reviewed by {request.admin_users.first_name} {request.admin_users.last_name} on{" "}
              {new Date(request.reviewed_at).toLocaleString()}
            </p>
          )}

          {showActions && request.status === "pending" && (
            <div className="flex gap-2 pt-4 border-t">
              <Button
                onClick={() => setSelectedRequest(request)}
                variant="default"
                disabled={isApproving || isRejecting}
              >
                Review Application
              </Button>
            </div>
          )}
        </CardContent>
      </Card>
    );
  };

  return (
    <>
      <Tabs defaultValue={initialTab} className="space-y-6">
        <TabsList className="grid w-full grid-cols-3 lg:w-[400px]">
          <TabsTrigger value="pending" className="gap-2">
            <Clock className="h-4 w-4" />
            Pending
            {pendingRequests.length > 0 && (
              <Badge variant="secondary" className="ml-1">
                {pendingRequests.length}
              </Badge>
            )}
          </TabsTrigger>
          <TabsTrigger value="approved" className="gap-2">
            <CheckCircle2 className="h-4 w-4" />
            Approved
            {approvedRequests.length > 0 && (
              <Badge variant="secondary" className="ml-1">
                {approvedRequests.length}
              </Badge>
            )}
          </TabsTrigger>
          <TabsTrigger value="rejected" className="gap-2">
            <XCircle className="h-4 w-4" />
            Rejected
            {rejectedRequests.length > 0 && (
              <Badge variant="secondary" className="ml-1">
                {rejectedRequests.length}
              </Badge>
            )}
          </TabsTrigger>
        </TabsList>

        <TabsContent value="pending" className="space-y-4">
          {pendingRequests.length === 0 ? (
            <Card className="border-dashed">
              <CardContent className="py-12 text-center">
                <div className="flex flex-col items-center gap-3">
                  <div className="p-3 bg-muted rounded-full">
                    <Clock className="h-8 w-8 text-muted-foreground" />
                  </div>
                  <div>
                    <p className="font-medium">No Pending Requests</p>
                    <p className="text-sm text-muted-foreground mt-1">
                      All merchant applications have been reviewed
                    </p>
                  </div>
                </div>
              </CardContent>
            </Card>
          ) : (
            pendingRequests.map((request) => renderRequestCard(request))
          )}
        </TabsContent>

        <TabsContent value="approved" className="space-y-4">
          {approvedRequests.length === 0 ? (
            <Card className="border-dashed">
              <CardContent className="py-12 text-center">
                <div className="flex flex-col items-center gap-3">
                  <div className="p-3 bg-green-100 dark:bg-green-900/30 rounded-full">
                    <CheckCircle2 className="h-8 w-8 text-green-600 dark:text-green-400" />
                  </div>
                  <div>
                    <p className="font-medium">No Approved Merchants Yet</p>
                    <p className="text-sm text-muted-foreground mt-1">
                      Approved merchants will appear here
                    </p>
                  </div>
                </div>
              </CardContent>
            </Card>
          ) : (
            approvedRequests.map((request) => renderRequestCard(request, false))
          )}
        </TabsContent>

        <TabsContent value="rejected" className="space-y-4">
          {rejectedRequests.length === 0 ? (
            <Card className="border-dashed">
              <CardContent className="py-12 text-center">
                <div className="flex flex-col items-center gap-3">
                  <div className="p-3 bg-red-100 dark:bg-red-900/30 rounded-full">
                    <XCircle className="h-8 w-8 text-red-600 dark:text-red-400" />
                  </div>
                  <div>
                    <p className="font-medium">No Rejected Merchants</p>
                    <p className="text-sm text-muted-foreground mt-1">
                      Rejected applications will appear here
                    </p>
                  </div>
                </div>
              </CardContent>
            </Card>
          ) : (
            rejectedRequests.map((request) => renderRequestCard(request, false))
          )}
        </TabsContent>
      </Tabs>

      {selectedRequest && (
        <Dialog open={!!selectedRequest} onOpenChange={() => setSelectedRequest(null)}>
          <DialogContent className="max-w-2xl max-h-[90vh] overflow-y-auto">
            <DialogHeader>
              <DialogTitle>Review Merchant Application</DialogTitle>
              <DialogDescription>
                Review the details and approve or reject this merchant registration
              </DialogDescription>
            </DialogHeader>

            <div className="space-y-4">
              {renderRequestCard(selectedRequest, false)}

              <div className="space-y-2">
                <Label htmlFor="admin-notes">Admin Notes (Optional)</Label>
                <Textarea
                  id="admin-notes"
                  placeholder="Add any internal notes about this review..."
                  value={adminNotes}
                  onChange={(e) => setAdminNotes(e.target.value)}
                  rows={3}
                />
              </div>
            </div>

            <DialogFooter className="gap-2">
              <Button
                variant="outline"
                onClick={() => setSelectedRequest(null)}
                disabled={isApproving || isRejecting}
              >
                Cancel
              </Button>
              <Button
                variant="destructive"
                onClick={() => setShowRejectDialog(true)}
                disabled={isApproving || isRejecting}
              >
                Reject
              </Button>
              <Button
                onClick={() => handleApprove(selectedRequest.id, selectedRequest)}
                disabled={isApproving || isRejecting}
              >
                {isApproving ? "Approving..." : "Approve"}
              </Button>
            </DialogFooter>
          </DialogContent>
        </Dialog>
      )}

      <Dialog open={showRejectDialog} onOpenChange={setShowRejectDialog}>
        <DialogContent>
          <DialogHeader>
            <DialogTitle>Reject Merchant Application</DialogTitle>
            <DialogDescription>
              Please provide a reason for rejecting this application
            </DialogDescription>
          </DialogHeader>

          <div className="space-y-2">
            <Label htmlFor="rejection-reason">Rejection Reason *</Label>
            <Textarea
              id="rejection-reason"
              placeholder="Explain why this application is being rejected..."
              value={rejectionReason}
              onChange={(e) => setRejectionReason(e.target.value)}
              rows={4}
              required
            />
          </div>

          <DialogFooter>
            <Button
              variant="outline"
              onClick={() => {
                setShowRejectDialog(false);
                setRejectionReason("");
              }}
              disabled={isRejecting}
            >
              Cancel
            </Button>
            <Button
              variant="destructive"
              onClick={() => handleReject(selectedRequest.id)}
              disabled={isRejecting || !rejectionReason.trim()}
            >
              {isRejecting ? "Rejecting..." : "Confirm Rejection"}
            </Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>
    </>
  );
}
