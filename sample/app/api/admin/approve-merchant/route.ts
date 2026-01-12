import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { NextRequest, NextResponse } from "next/server";

export async function POST(request: NextRequest) {
  try {
    const supabase = await createClient();
    const supabaseAdmin = createAdminClient();
    const body = await request.json();
    const { requestId, adminNotes } = body;

    const { data: { user } } = await supabase.auth.getUser();
    if (!user) {
      return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    }

    const { data: adminUser } = await supabase
      .from("admin_users")
      .select("id")
      .eq("auth_id", user.id)
      .single();

    if (!adminUser) {
      return NextResponse.json({ error: "Not an admin user" }, { status: 403 });
    }

    const { data: requestData, error: requestError } = await supabase
      .from("merchant_approval_requests")
      .select("*")
      .eq("id", requestId)
      .single();

    if (requestError || !requestData) {
      return NextResponse.json({ error: "Request not found" }, { status: 404 });
    }

    const submittedData = requestData.submitted_data || {};
    let merchantUserId = requestData.merchant_user_id;
    let restaurantId = requestData.restaurant_id;

    if (requestData.request_type === 'new_registration' && !requestData.merchant_user_id) {
      const { data: authData, error: authError } = await supabaseAdmin.auth.admin.createUser({
        email: submittedData.email,
        password: submittedData.password_hash || 'TempPassword123!',
        email_confirm: true,
        user_metadata: {
          first_name: submittedData.first_name,
          last_name: submittedData.last_name,
        }
      });

      if (authError || !authData.user) {
        console.error('Auth creation failed:', authError);
        return NextResponse.json({ 
          error: `Failed to create auth user: ${authError?.message || 'No user returned'}` 
        }, { status: 500 });
      }

      const authUserId = authData.user.id;

      const { data: restaurant, error: restaurantError } = await supabaseAdmin
        .from("restaurants")
        .insert({
          restaurant_name: submittedData.restaurant_name || submittedData.business_name,
          business_name: submittedData.business_name || submittedData.restaurant_name,
          address: submittedData.address,
          phone: submittedData.phone,
          email: submittedData.email,
          tin: submittedData.tin,
          business_permit: submittedData.business_permit,
          operating_hours: submittedData.operating_hours,
          owner_id: authUserId,
          is_verified: true,
          is_active: true,
        })
        .select()
        .single();

      if (restaurantError || !restaurant) {
        console.error('Restaurant creation failed:', restaurantError);
        await supabaseAdmin.auth.admin.deleteUser(authUserId);
        return NextResponse.json({ 
          error: `Failed to create restaurant: ${restaurantError?.message || 'No restaurant returned'}` 
        }, { status: 500 });
      }

      restaurantId = restaurant.id;

      const { data: merchantUser, error: merchantError } = await supabaseAdmin
        .from("merchant_users")
        .insert({
          auth_id: authUserId,
          restaurant_id: restaurantId,
          email: submittedData.email,
          first_name: submittedData.first_name,
          last_name: submittedData.last_name,
          phone_number: submittedData.phone,
          role: 'owner',
          is_active: true,
        })
        .select()
        .single();

      if (merchantError || !merchantUser) {
        console.error('Merchant user creation failed:', merchantError);
        await supabaseAdmin.auth.admin.deleteUser(authUserId);
        await supabaseAdmin.from("restaurants").delete().eq("id", restaurantId);
        return NextResponse.json({ 
          error: `Failed to create merchant user: ${merchantError?.message || 'No merchant user returned'}` 
        }, { status: 500 });
      }

      merchantUserId = merchantUser.id;
    }

    if (!merchantUserId || !restaurantId) {
      return NextResponse.json({ 
        error: 'Account creation incomplete - missing merchant user or restaurant ID' 
      }, { status: 500 });
    }

    if (restaurantId) {
      await supabaseAdmin
        .from("restaurants")
        .update({ is_verified: true })
        .eq("id", restaurantId);
    }

    const { error: updateError } = await supabase
      .from("merchant_approval_requests")
      .update({
        status: "approved",
        reviewed_by: adminUser.id,
        reviewed_at: new Date().toISOString(),
        admin_notes: adminNotes || null,
        merchant_user_id: merchantUserId,
        restaurant_id: restaurantId,
      })
      .eq("id", requestId);

    if (updateError) {
      return NextResponse.json({ 
        error: `Failed to update request: ${updateError.message}` 
      }, { status: 500 });
    }

    await supabase.from("admin_activity_log").insert({
      admin_id: adminUser.id,
      action: "approved_merchant",
      resource_type: "merchant_approval_request",
      resource_id: requestId,
      details: { 
        restaurant_id: restaurantId, 
        merchant_user_id: merchantUserId,
        notes: adminNotes 
      },
    });

    return NextResponse.json({ 
      success: true,
      merchantUserId,
      restaurantId 
    });

  } catch (error) {
    console.error("Error in approve-merchant API:", error);
    return NextResponse.json({ 
      error: error instanceof Error ? error.message : "Unknown error" 
    }, { status: 500 });
  }
}
