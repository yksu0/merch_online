import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Quick SQL executor for Supabase
/// Usage: dart run tools/execute_sql.dart "SELECT * FROM merchant_users"
void main(List<String> args) async {
  if (args.isEmpty) {
    print('❌ Usage: dart run tools/execute_sql.dart "YOUR SQL QUERY"');
    print('📝 Example: dart run tools/execute_sql.dart "SELECT * FROM merchant_users LIMIT 5"');
    exit(1);
  }

  try {
    // Load environment variables
    await dotenv.load(fileName: ".env");

    // Initialize Supabase
    await Supabase.initialize(
      url: dotenv.env['SUPABASE_URL']!,
      anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
    );

    final supabase = Supabase.instance.client;
    final sql = args.join(' ');

    print('🔄 Executing SQL...\n');
    print('Query: $sql\n');

    // Execute the SQL query
    final response = await supabase.rpc('exec_sql', params: {'query': sql});

    print('✅ Success!\n');
    print('Result:');
    print(response);
  } catch (e) {
    print('❌ Error executing SQL:');
    print(e);
    exit(1);
  }

  exit(0);
}
