const { createClient } = require('@supabase/supabase-js');
require('dotenv').config();
const fs = require('fs');
const path = require('path');

/**
 * Backup Supabase database schema and data
 * Creates a timestamped backup file with all accessible data
 */

async function backupDatabase() {
  const timestamp = new Date().toISOString().replace(/[:.]/g, '-').split('T')[0];
  const backupDir = path.join(__dirname, '..', 'backups');
  const backupFile = path.join(backupDir, `supabase-backup-${timestamp}.json`);

  console.log('🔄 Starting Supabase Backup...\n');

  try {
    // Create backups directory if it doesn't exist
    if (!fs.existsSync(backupDir)) {
      fs.mkdirSync(backupDir, { recursive: true });
      console.log('📁 Created backups directory\n');
    }

    // Create Supabase client
    const supabase = createClient(
      process.env.SUPABASE_URL,
      process.env.SUPABASE_ANON_KEY
    );

    const backup = {
      timestamp: new Date().toISOString(),
      project_url: process.env.SUPABASE_URL,
      tables: {}
    };

    // List of tables to backup
    const tables = [
      'merchant_users',
      'merchant_approval_requests',
      'staff_invites',
      'password_reset_requests',
      'security_logs',
      'activity_logs'
    ];

    console.log('📊 Backing up tables...\n');

    for (const table of tables) {
      try {
        console.log(`   🔄 ${table}...`);
        
        const { data, error, count } = await supabase
          .from(table)
          .select('*', { count: 'exact' });

        if (error) {
          console.log(`   ⚠️  ${table}: ${error.message}`);
          backup.tables[table] = {
            error: error.message,
            code: error.code,
            data: []
          };
        } else {
          console.log(`   ✅ ${table}: ${count || data?.length || 0} rows`);
          backup.tables[table] = {
            count: count || data?.length || 0,
            data: data || []
          };
        }
      } catch (err) {
        console.log(`   ❌ ${table}: ${err.message}`);
        backup.tables[table] = {
          error: err.message,
          data: []
        };
      }
    }

    // Save backup to file
    console.log(`\n💾 Saving backup to: ${backupFile}`);
    fs.writeFileSync(backupFile, JSON.stringify(backup, null, 2), 'utf8');

    // Also create a summary file
    const summaryFile = path.join(backupDir, `backup-summary-${timestamp}.txt`);
    let summary = `Supabase Backup Summary\n`;
    summary += `${'='.repeat(50)}\n`;
    summary += `Date: ${new Date().toLocaleString()}\n`;
    summary += `Project: ${process.env.SUPABASE_URL}\n\n`;
    summary += `Tables Backed Up:\n`;
    summary += `${'-'.repeat(50)}\n`;

    let totalRows = 0;
    for (const [table, info] of Object.entries(backup.tables)) {
      const rows = info.count || 0;
      totalRows += rows;
      const status = info.error ? '❌ ERROR' : '✅';
      summary += `${status} ${table.padEnd(30)} ${rows} rows\n`;
      if (info.error) {
        summary += `   Error: ${info.error}\n`;
      }
    }

    summary += `\n${'='.repeat(50)}\n`;
    summary += `Total Rows: ${totalRows}\n`;
    summary += `Backup File: ${path.basename(backupFile)}\n`;

    fs.writeFileSync(summaryFile, summary, 'utf8');

    console.log('\n' + summary);
    console.log('✅ Backup Complete!\n');
    console.log('📄 Files created:');
    console.log(`   - ${backupFile}`);
    console.log(`   - ${summaryFile}\n`);

    return true;

  } catch (error) {
    console.error('\n❌ Backup Error:', error.message);
    console.error(error);
    return false;
  }
}

backupDatabase().then(success => {
  process.exit(success ? 0 : 1);
});
