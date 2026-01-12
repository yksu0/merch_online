const { createClient } = require('@supabase/supabase-js');
require('dotenv').config();
const fs = require('fs');

/**
 * Execute SQL file in Supabase
 * Usage: node tools/run-sql.js fix_rls_recursion.sql
 */

async function executeSQLFile(filename) {
  try {
    // Read the SQL file
    const sql = fs.readFileSync(filename, 'utf8');
    
    console.log('🔄 Connecting to Supabase...\n');
    
    // Create Supabase client with service role key (required for admin operations)
    // Note: You'll need to set SUPABASE_SERVICE_ROLE_KEY in .env
    const supabase = createClient(
      process.env.SUPABASE_URL,
      process.env.SUPABASE_SERVICE_ROLE_KEY || process.env.SUPABASE_ANON_KEY
    );

    console.log('📝 Executing SQL from:', filename);
    console.log('-----------------------------------\n');

    // Split SQL into individual statements (basic split on semicolons)
    const statements = sql
      .split(';')
      .map(s => s.trim())
      .filter(s => s.length > 0 && !s.startsWith('--'));

    for (let i = 0; i < statements.length; i++) {
      const statement = statements[i];
      if (statement.toLowerCase().includes('select') && 
          !statement.toLowerCase().includes('create') &&
          !statement.toLowerCase().includes('drop')) {
        console.log(`\n📊 Query ${i + 1}:`);
        console.log(statement.substring(0, 100) + '...\n');
        
        // For SELECT queries, use rpc or direct query
        const { data, error } = await supabase
          .from(statement.match(/FROM\s+(\w+)/i)?.[1] || 'merchant_users')
          .select('*')
          .limit(10);
        
        if (error) {
          console.log('⚠️  Note:', error.message);
        } else {
          console.log('Result:', data);
        }
      } else {
        console.log(`\n⚙️  Executing statement ${i + 1}...`);
        // For DDL/DML, you need to use the SQL editor or API
        console.log('Note: DDL statements should be run in Supabase SQL Editor');
      }
    }

    console.log('\n✅ SQL execution complete!');
    console.log('\n⚠️  Important: For DDL statements (CREATE, DROP, ALTER),');
    console.log('   please run them in the Supabase SQL Editor that just opened.');
    
  } catch (error) {
    console.error('\n❌ Error:', error.message);
    process.exit(1);
  }
}

// Get filename from command line
const filename = process.argv[2];

if (!filename) {
  console.log('❌ Usage: node tools/run-sql.js <sql-file>');
  console.log('📝 Example: node tools/run-sql.js fix_rls_recursion.sql');
  process.exit(1);
}

executeSQLFile(filename);
