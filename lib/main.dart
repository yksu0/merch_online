import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'core/theme/app_theme.dart';
import 'core/config/app_performance.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/reset_password_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Load environment variables
    await dotenv.load(fileName: ".env");

    // Initialize Supabase with secure configuration
    await Supabase.initialize(
      url: dotenv.env['SUPABASE_URL']!,
      anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
      authOptions: const FlutterAuthClientOptions(
        authFlowType: AuthFlowType.pkce,
        autoRefreshToken: true,
      ),
      realtimeClientOptions: const RealtimeClientOptions(
        logLevel: RealtimeLogLevel.info,
      ),
    );

    // Configure performance optimizations
    AppPerformance.configureImageCache();

    debugPrint('✅ Supabase initialized successfully');
    debugPrint('✅ Performance optimizations configured');
  } catch (e) {
    debugPrint('❌ Error initializing app: $e');
    debugPrint('Make sure you have created a .env file with your credentials');
  }

  runApp(
    const ProviderScope(
      child: GoTaweeMerchantApp(),
    ),
  );
}

class GoTaweeMerchantApp extends StatelessWidget {
  const GoTaweeMerchantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Go Tawee Merchant',
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/reset-password': (context) => const ResetPasswordPage(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
