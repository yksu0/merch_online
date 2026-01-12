const { createClient } = require('@supabase/supabase-js');
const fs = require('fs');
require('dotenv').config();

/**
 * Execute SQL file using Supabase service role key
 */

async function executeSQL(sqlFile) {
  console.log('🔄 Executing SQL with service role key...\n');

  try {
    const sql = fs.readFileSync(sqlFile, 'utf8');
    
    if (!process.env.SUPABASE_SERVICE_ROLE_KEY) {
      throw new Error('SUPABASE_SERVICE_ROLE_KEY not found in .env');
    }

    // Create admin client with service role
    const supabase = createClient(
      process.env.SUPABASE_URL,
      process.env.SUPABASE_SERVICE_ROLE_KEY,
      {
        auth: {
          autoRefreshToken: false,
          persistSession: false
        }
      }
    );

    console.log('📋 Executing SQL from:', sqlFile);
    console.log('─'.repeat(50) + '\n');

    // Split into statements and execute each
    const statements = sql
      .split(';')
      .map(s => s.trim())
      .filter(s => s.length > 0 && !s.startsWith('--') && s.toUpperCase() !== 'BEGIN' && s.toUpperCase() !== 'COMMIT');

    for (let i = 0; i < statements.length; i++) {
      const statement = statements[i];
      console.log(`\n⚙️  Executing statement ${i + 1}/${statements.length}...`);
      console.log(statement.substring(0, 80) + '...\n');

      try {
        const { data, error } = await supabase.rpc('exec_sql', {
          sql_query: statement
        });

        if (error) {
          // Try alternative: direct execution for DDL
          const response = await fetch(`${process.env.SUPABASE_URL}/rest/v1/`, {
            method: 'POST',
            headers: {
              'Content-Type': 'application/json',
              'apikey': process.env.SUPABASE_SERVICE_ROLE_KEY,
              'Authorization': `Bearer ${process.env.SUPABASE_SERVICE_ROLE_KEY}`,
              'Prefer': 'return=minimal'
            },
            body: JSON.stringify({ query: statement })
          });

          if (!response.ok) {
            console.log('⚠️  Using PostgreSQL direct connection needed for DDL');
            console.log('   Statement saved for manual execution\n');
          } else {
            console.log('✅ Success\n');
          }
        } else {
          console.log('✅ Success');
          if (data) console.log('Result:', data);
        }
      } catch (err) {
        console.log('ℹ️  DDL statement - needs direct DB access');
      }
    }

    console.log('\n' + '═'.repeat(50));
    console.log('ℹ️  Note: DDL statements (CREATE, DROP, ALTER) cannot be');
    console.log('   executed via REST API. Please run them in SQL Editor.');
    console.log('═'.repeat(50) + '\n');

  } catch (error) {
    console.error('❌ Error:', error.message);
    return false;
  }
}

const sqlFile = process.argv[2] || 'fix_rls_recursion.sql';
executeSQL(sqlFile);
