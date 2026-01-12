"use client";

import { useState } from "react";
import { useRouter } from "next/navigation";
import { createClient } from "@/lib/supabase/client";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";
import { Badge } from "@/components/ui/badge";
import { Alert, AlertDescription } from "@/components/ui/alert";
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

interface RiderApprovalListProps {
  pendingRequests: any[];
  approvedRequests: any[];
  rejectedRequests: any[];
  riderDocuments: any[];
  initialTab: string;
}

export function RiderApprovalList({
  pendingRequests,
  approvedRequests,
  rejectedRequests,
  riderDocuments,
  initialTab,
}: RiderApprovalListProps) {
  const [selectedRequest, setSelectedRequest] = useState<any>(null);
  const [isApproving, setIsApproving] = useState(false);
  const [isRejecting, setIsRejecting] = useState(false);
  const [rejectionReason, setRejectionReason] = useState("");
  const [adminNotes, setAdminNotes] = useState("");
  const [showRejectDialog, setShowRejectDialog] = useState(false);
  const router = useRouter();
  const supabase = createClient();

  const getRiderDocuments = (riderId: string) => {
    return riderDocuments.filter(doc => doc.rider_id === riderId);
  };

  const handleApprove = async (requestId: string, riderId: string) => {
    setIsApproving(true);
    try {
      const { data: { user } } = await supabase.auth.getUser();
      const { data: adminUser } = await supabase
        .from("admin_users")
        .select("id")
        .eq("auth_id", user?.id)
        .single();

      await supabase
        .from("rider_approval_requests")
        .update({
          status: "approved",
          reviewed_by: adminUser?.id,
          reviewed_at: new Date().toISOString(),
          admin_notes: adminNotes || null,
        })
        .eq("id", requestId);

      await supabase
        .from("riders")
        .update({ 
          is_verified: true,
          is_active: true,
        })
        .eq("id", riderId);

      await supabase.from("admin_activity_log").insert({
        admin_id: adminUser?.id,
        action: "approved_rider",
        resource_type: "rider_approval_request",
        resource_id: requestId,
        details: { rider_id: riderId, notes: adminNotes },
      });

      router.refresh();
      setSelectedRequest(null);
      setAdminNotes("");
    } catch (error) {
      console.error("Error approving rider:", error);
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
        .from("rider_approval_requests")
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
        action: "rejected_rider",
        resource_type: "rider_approval_request",
        resource_id: requestId,
        details: { reason: rejectionReason, notes: adminNotes },
      });

      router.refresh();
      setShowRejectDialog(false);
      setSelectedRequest(null);
      setRejectionReason("");
      setAdminNotes("");
    } catch (error) {
      console.error("Error rejecting rider:", error);
    } finally {
      setIsRejecting(false);
    }
  };

  const renderRequestCard = (request: any, showActions = true) => {
    const rider = request.riders;
    const documents = rider ? getRiderDocuments(rider.id) : [];

    return (
      <Card key={request.id} className="mb-4">
        <CardHeader>
          <div className="flex items-start justify-between">
            <div>
              <CardTitle className="text-xl">
                {rider?.first_name} {rider?.last_name}
              </CardTitle>
              <CardDescription>
                {rider?.email} • {rider?.phone_number}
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
              <p className="font-medium">Vehicle Type</p>
              <p className="text-muted-foreground capitalize">{rider?.vehicle_type || "N/A"}</p>
            </div>
            <div>
              <p className="font-medium">Plate Number</p>
              <p className="text-muted-foreground">{rider?.vehicle_plate_number || "N/A"}</p>
            </div>
            <div>
              <p className="font-medium">License Number</p>
              <p className="text-muted-foreground">{rider?.license_number || "N/A"}</p>
            </div>
            <div>
              <p className="font-medium">Current Status</p>
              <p className="text-muted-foreground capitalize">{rider?.current_status || "N/A"}</p>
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

          {documents.length > 0 && (
            <div>
              <p className="font-medium mb-2">Submitted Documents</p>
              <div className="grid grid-cols-2 gap-2">
                {documents.map((doc: any) => (
                  <div key={doc.id} className="flex items-center justify-between p-2 border rounded">
                    <div className="flex items-center gap-2">
                      <span className="text-sm capitalize">
                        {doc.document_type?.replace('_', ' ')}
                      </span>
                      <Badge variant={
                        doc.verification_status === "approved" ? "default" :
                        doc.verification_status === "rejected" ? "destructive" :
                        "secondary"
                      } className="text-xs">
                        {doc.verification_status}
                      </Badge>
                    </div>
                    {doc.document_url && (
                      <a 
                        href={doc.document_url} 
                        target="_blank" 
                        rel="noopener noreferrer"
                        className="text-xs text-primary hover:underline"
                      >
                        View
                      </a>
                    )}
                  </div>
                ))}
              </div>
            </div>
          )}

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
      <Tabs defaultValue={initialTab} className="space-y-4">
        <TabsList>
          <TabsTrigger value="pending">
            Pending ({pendingRequests.length})
          </TabsTrigger>
          <TabsTrigger value="approved">
            Approved ({approvedRequests.length})
          </TabsTrigger>
          <TabsTrigger value="rejected">
            Rejected ({rejectedRequests.length})
          </TabsTrigger>
        </TabsList>

        <TabsContent value="pending" className="space-y-4">
          {pendingRequests.length === 0 ? (
            <Card>
              <CardContent className="py-8 text-center text-muted-foreground">
                No pending rider requests
              </CardContent>
            </Card>
          ) : (
            pendingRequests.map((request) => renderRequestCard(request))
          )}
        </TabsContent>

        <TabsContent value="approved" className="space-y-4">
          {approvedRequests.length === 0 ? (
            <Card>
              <CardContent className="py-8 text-center text-muted-foreground">
                No approved rider requests
              </CardContent>
            </Card>
          ) : (
            approvedRequests.map((request) => renderRequestCard(request, false))
          )}
        </TabsContent>

        <TabsContent value="rejected" className="space-y-4">
          {rejectedRequests.length === 0 ? (
            <Card>
              <CardContent className="py-8 text-center text-muted-foreground">
                No rejected rider requests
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
              <DialogTitle>Review Rider Application</DialogTitle>
              <DialogDescription>
                Review the details and approve or reject this rider registration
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
                onClick={() => handleApprove(selectedRequest.id, selectedRequest.riders.id)}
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
            <DialogTitle>Reject Rider Application</DialogTitle>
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
