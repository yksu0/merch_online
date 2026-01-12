const { createClient } = require('@supabase/supabase-js');
require('dotenv').config();

/**
 * Test Supabase connection and display database info
 */

async function testConnection() {
  console.log('🔄 Testing Supabase Connection...\n');

  try {
    // Check if env variables exist
    if (!process.env.SUPABASE_URL || !process.env.SUPABASE_ANON_KEY) {
      throw new Error('Missing SUPABASE_URL or SUPABASE_ANON_KEY in .env file');
    }

    console.log('📋 Configuration:');
    console.log('   URL:', process.env.SUPABASE_URL);
    console.log('   Key:', process.env.SUPABASE_ANON_KEY.substring(0, 20) + '...\n');

    // Create client
    const supabase = createClient(
      process.env.SUPABASE_URL,
      process.env.SUPABASE_ANON_KEY
    );

    // Test 1: Check auth status
    console.log('🔐 Testing authentication...');
    const { data: { session }, error: authError } = await supabase.auth.getSession();
    if (authError) {
      console.log('   ⚠️  Not authenticated (expected for anon key)');
    } else {
      console.log('   ✅ Auth system responsive');
    }

    // Test 2: Try to query merchant_users (should work with RLS)
    console.log('\n📊 Testing database access...');
    const { data: users, error: usersError, count } = await supabase
      .from('merchant_users')
      .select('*', { count: 'exact', head: false })
      .limit(1);

    if (usersError) {
      console.log('   ⚠️  Query Error:', usersError.message);
      console.log('   Code:', usersError.code);
      
      if (usersError.code === '42P17') {
        console.log('\n   ❌ INFINITE RECURSION DETECTED!');
        console.log('   This confirms the RLS policy needs to be fixed.\n');
      }
    } else {
      console.log('   ✅ Database accessible');
      console.log('   Total users:', count || 'unknown');
    }

    // Test 3: List available tables (using information_schema)
    console.log('\n📋 Checking database tables...');
    const { data: tables, error: tablesError } = await supabase
      .from('merchant_approval_requests')
      .select('*', { count: 'exact', head: true });

    if (!tablesError) {
      console.log('   ✅ Can access merchant_approval_requests table');
    }

    // Test 4: Check RLS policies
    console.log('\n🔒 Checking RLS policies...');
    const { data: policies, error: policiesError } = await supabase
      .rpc('get_policies_info')
      .select();

    if (policiesError) {
      console.log('   ℹ️  Cannot query policies directly (requires service role)');
    } else {
      console.log('   ✅ Policies queryable:', policies?.length || 0);
    }

    console.log('\n' + '='.repeat(50));
    console.log('✅ CONNECTION TEST COMPLETE');
    console.log('='.repeat(50));

    if (usersError?.code === '42P17') {
      console.log('\n⚠️  ACTION REQUIRED:');
      console.log('   Run the fix_rls_recursion.sql to fix the infinite loop\n');
      return false;
    }

    console.log('\n✅ Connection is healthy!\n');
    return true;

  } catch (error) {
    console.error('\n❌ Connection Error:', error.message);
    console.error('\nDetails:', error);
    return false;
  }
}

testConnection().then(success => {
  process.exit(success ? 0 : 1);
});
