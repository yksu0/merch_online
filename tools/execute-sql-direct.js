const fs = require('fs');
const { exec } = require('child_process');
const util = require('util');
const execPromise = util.promisify(exec);
require('dotenv').config();

/**
 * Execute SQL file using Supabase SQL API
 * This bypasses the browser SQL editor
 */

async function executeSQLDirect(sqlFile) {
  console.log('🔄 Executing SQL directly via Supabase API...\n');

  try {
    // Read the SQL file
    const sql = fs.readFileSync(sqlFile, 'utf8');
    
    // Clean up the SQL (remove comments and empty lines for API call)
    const cleanedSQL = sql
      .split('\n')
      .filter(line => !line.trim().startsWith('--') && line.trim().length > 0)
      .join('\n');

    console.log('📋 SQL to execute:');
    console.log('─'.repeat(50));
    console.log(cleanedSQL.substring(0, 200) + '...\n');

    // Extract project ref from URL
    const projectRef = process.env.SUPABASE_URL.match(/https:\/\/([^.]+)\.supabase\.co/)[1];
    
    console.log(`🔗 Project: ${projectRef}`);
    console.log('🔑 Using anon key (limited permissions)');
    console.log('\n⚠️  Note: DDL operations require DB password or service role key\n');

    // Create a temporary SQL file for psql
    const tempFile = 'temp_execute.sql';
    fs.writeFileSync(tempFile, cleanedSQL, 'utf8');

    // Option 1: Try using psql if available (requires database password)
    console.log('Attempting direct database connection...\n');
    
    const dbUrl = `postgresql://postgres.[${projectRef}]:[YOUR-PASSWORD]@aws-0-us-east-1.pooler.supabase.com:6543/postgres`;
    
    console.log('To execute this SQL, you have 3 options:\n');
    console.log('1️⃣  Use the browser SQL editor (already opened)');
    console.log('2️⃣  Use psql command line (requires DB password):');
    console.log(`    psql "${dbUrl}" -f ${sqlFile}\n`);
    console.log('3️⃣  Use Supabase service role key:');
    console.log('    Add SUPABASE_SERVICE_ROLE_KEY to .env file\n');

    // Check if service role key is available
    if (process.env.SUPABASE_SERVICE_ROLE_KEY) {
      console.log('✅ Service role key found! Attempting execution...\n');
      
      const fetch = (await import('node-fetch')).default;
      const response = await fetch(
        `${process.env.SUPABASE_URL}/rest/v1/rpc/exec_sql`,
        {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json',
            'apikey': process.env.SUPABASE_SERVICE_ROLE_KEY,
            'Authorization': `Bearer ${process.env.SUPABASE_SERVICE_ROLE_KEY}`
          },
          body: JSON.stringify({ query: cleanedSQL })
        }
      );

      if (!response.ok) {
        console.log('❌ API Error:', response.status, response.statusText);
        const error = await response.text();
        console.log('Details:', error);
      } else {
        const result = await response.json();
        console.log('✅ SQL executed successfully!');
        console.log('Result:', result);
      }
    } else {
      console.log('ℹ️  For automated execution, get your service role key from:');
      console.log('   https://app.supabase.com/project/' + projectRef + '/settings/api\n');
      console.log('📝 Recommendation: Copy the SQL and paste it in the browser editor');
      console.log('   (Already opened in VS Code Simple Browser)\n');
    }

    // Clean up temp file
    if (fs.existsSync(tempFile)) {
      fs.unlinkSync(tempFile);
    }

  } catch (error) {
    console.error('\n❌ Error:', error.message);
    return false;
  }
}

const sqlFile = process.argv[2] || 'fix_rls_recursion.sql';
executeSQLDirect(sqlFile);
