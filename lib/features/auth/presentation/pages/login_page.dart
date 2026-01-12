import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/common_widgets.dart';
import '../../../../core/utils/app_utils.dart';
import '../../../../shared/widgets/main_app_wrapper.dart';
import '../../../../shared/models/user_model.dart';
import '../../../../shared/models/activity_log_model.dart';
import '../../../../core/providers/supabase_providers.dart';
import 'owner_registration_page.dart';
import 'staff_registration_page.dart';
import 'forgot_password_page.dart';

/// Login page for both Owner and Staff authentication
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final supabaseService = ref.read(supabaseServiceProvider);
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      // Attempt login
      final response = await supabaseService.signIn(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw Exception('Login failed: No user returned');
      }

      // Get merchant user profile
      final merchantUser = await supabaseService.getMerchantUserByAuthId(
        response.user!.id,
      );

      if (merchantUser == null) {
        // User authenticated but no merchant profile
        await supabaseService.signOut();
        throw Exception(
          'Account not found. Please contact admin or register.',
        );
      }

      // Check if user is active
      if (!merchantUser.isActive) {
        await supabaseService.signOut();
        throw Exception(
          'Your account has been deactivated. Please contact support.',
        );
      }

      // Log successful login
      await supabaseService.logActivity(
        userId: merchantUser.id,
        restaurantId: merchantUser.restaurantId,
        activityType: ActivityType.login,
        description: 'User logged in',
        metadata: {'email': email, 'role': merchantUser.role.toString()},
      );

      if (mounted) {
        AppUtils.showSnackBar(
          context,
          'Welcome back, ${merchantUser.firstName}!',
        );
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => MainAppWrapper(
              userRole: merchantUser.role,
              initialPageIndex: 0,
            ),
          ),
        );
      }
    } on AuthException catch (e) {
      if (mounted) {
        String errorMessage = 'Login failed';
        
        // Handle specific auth errors
        if (e.message.contains('Invalid login credentials')) {
          errorMessage = 'Invalid email or password';
          // Log failed attempt
          try {
            await Supabase.instance.client.rpc(
              'log_failed_login',
              params: {
                'user_email': _emailController.text.trim(),
                'ip_addr': null,
              },
            );
          } catch (_) {}
        } else if (e.message.contains('Email not confirmed')) {
          errorMessage = 'Please verify your email before logging in';
        } else {
          errorMessage = 'Login failed: ${e.message}';
        }
        
        AppUtils.showSnackBar(context, errorMessage, isError: true);
      }
    } catch (error) {
      if (mounted) {
        AppUtils.showSnackBar(
          context,
          error.toString().replaceAll('Exception: ', ''),
          isError: true,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.porcelain,
      body: LoadingOverlay(
        isLoading: _isLoading,
        message: 'Signing you in...',
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        SizedBox(height: constraints.maxHeight > 700 ? 48 : 24),

                        _buildHeader(),

                        const SizedBox(height: 40),

                        _buildLoginForm(),

                        const SizedBox(height: 24),

                        _buildAdditionalOptions(),

                        const SizedBox(height: 24),

                        _buildStaffRegistrationLink(),

                        const SizedBox(height: 24),

                        _buildTemporaryNavigationButtons(),

                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        // Go Tawee Logo
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.10),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/images/Logo.png',
              width: 120,
              height: 120,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.white,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    color: AppColors.statusOffline.withOpacity(0.6),
                    size: 32,
                  ),
                );
              },
            ),
          ),
        ),
        
        const SizedBox(height: AppDimensions.componentSpacing),
        
        Text(
          'Go Tawee Merchant',
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
            color: AppColors.turfGreen,
            fontWeight: AppTypography.bold,
          ),
        ),
        
        const SizedBox(height: AppDimensions.elementSpacing),
        
        Text(
          'Restaurant Management Portal',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppColors.evergreen.withOpacity(0.7),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildLoginForm() {
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: AppColors.evergreen.withOpacity(0.2),
        width: 1,
      ),
    );

    final focusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(
        color: AppColors.turfGreen,
        width: 1,
      ),
    );

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Sign In',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.evergreen,
                fontWeight: AppTypography.semiBold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 24),

            Text(
              'Email Address',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.evergreen,
                fontWeight: AppTypography.medium,
              ),
            ),

            const SizedBox(height: 8),

            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              enabled: !_isLoading,
              decoration: InputDecoration(
                hintText: 'Enter your email',
                prefixIcon: Icon(
                  Icons.email,
                  color: AppColors.evergreen.withOpacity(0.5),
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                enabledBorder: inputBorder,
                focusedBorder: focusedBorder,
              ),
              validator: ValidationUtils.validateEmail,
            ),

            const SizedBox(height: 20),

            Text(
              'Password',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.evergreen,
                fontWeight: AppTypography.medium,
              ),
            ),

            const SizedBox(height: 8),

            TextFormField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              enabled: !_isLoading,
              decoration: InputDecoration(
                hintText: 'Enter your password',
                prefixIcon: Icon(
                  Icons.lock,
                  color: AppColors.evergreen.withOpacity(0.5),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility : Icons.visibility_off,
                    color: AppColors.evergreen.withOpacity(0.5),
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                enabledBorder: inputBorder,
                focusedBorder: focusedBorder,
              ),
              validator: (value) => ValidationUtils.validateRequired(value, 'Password'),
            ),

            const SizedBox(height: 8),

            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _isLoading ? null : _handleForgotPassword,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.turfGreen,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  minimumSize: const Size(0, 0),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  'Forgot Password?',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.turfGreen,
                    fontWeight: AppTypography.medium,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _handleLogin,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.turfGreen,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text('Sign In'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdditionalOptions() {
    return Column(
      children: [
        // Divider with text
        Row(
          children: [
            Expanded(
              child: Divider(
                color: AppColors.evergreen.withOpacity(0.2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.componentSpacing),
              child: Text(
                'New Business?',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.evergreen.withOpacity(0.6),
                ),
              ),
            ),
            Expanded(
              child: Divider(
                color: AppColors.evergreen.withOpacity(0.2),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: AppDimensions.componentSpacing),
        
        SizedBox(
          height: 52,
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: _isLoading ? null : _handleOwnerRegistration,
            icon: const Icon(Icons.business, size: 20),
            label: const Text('Register Your Restaurant'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.turfGreen,
              side: const BorderSide(color: AppColors.turfGreen, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              textStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStaffRegistrationLink() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(
            Icons.people,
            size: 48,
            color: AppColors.amberFlame,
          ),
          
          const SizedBox(height: AppDimensions.elementSpacing),
          
          Text(
            'Restaurant Staff Member?',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.evergreen,
              fontWeight: AppTypography.semiBold,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppDimensions.elementSpacing / 2),
          
          Text(
            'Ask your manager for an invite code to create your account',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.evergreen.withOpacity(0.6),
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppDimensions.componentSpacing),
          
          TextButton.icon(
            onPressed: _isLoading ? null : _handleStaffRegistration,
            icon: const Icon(Icons.how_to_reg, size: 20),
            label: const Text('Join with Invite Code'),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.turfGreen,
              textStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTemporaryNavigationButtons() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.developer_mode,
                color: AppColors.turfGreen,
                size: AppDimensions.iconMd,
              ),
              const SizedBox(width: AppDimensions.elementSpacing),
              Text(
                'Demo Navigation',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.turfGreen,
                  fontWeight: AppTypography.bold,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.componentSpacing),
          
          SizedBox(
            height: 52,
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _navigateToMainApp(UserRole.owner),
              icon: const Icon(Icons.admin_panel_settings, size: 20),
              label: const Text('Enter as Owner'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.evergreen,
                side: BorderSide(color: AppColors.evergreen.withOpacity(0.2), width: 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            height: 52,
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _navigateToMainApp(UserRole.staff),
              icon: const Icon(Icons.work, size: 20),
              label: const Text('Enter as Staff'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.evergreen,
                side: BorderSide(color: AppColors.evergreen.withOpacity(0.2), width: 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleForgotPassword() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ForgotPasswordPage(),
      ),
    );
  }

  void _handleOwnerRegistration() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const OwnerRegistrationPage(),
      ),
    );
  }

  void _handleStaffRegistration() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const StaffRegistrationPage(),
      ),
    );
  }

  void _navigateToMainApp(UserRole role) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MainAppWrapper(
          userRole: role,
          initialPageIndex: 0,
        ),
      ),
    );
  }
}