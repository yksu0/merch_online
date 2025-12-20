import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/common_widgets.dart';
import '../../../../core/utils/app_utils.dart';
import '../../../../shared/widgets/main_app_wrapper.dart';
import '../../../../shared/widgets/sidebar_navigation.dart';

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
      // TODO: Implement actual authentication logic
      await Future.delayed(const Duration(seconds: 2)); // Simulate API call
      
      if (mounted) {
        AppUtils.showSnackBar(
          context,
          'Login successful! Welcome to Go Tawee Merchant',
        );
        // TODO: Navigate to main app based on user role
      }
    } catch (error) {
      if (mounted) {
        AppUtils.showSnackBar(
          context,
          'Login failed: ${error.toString()}',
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
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.containerPadding),
            child: Column(
              children: [
                const SizedBox(height: AppDimensions.sectionSpacing * 2),
                
                // Logo and App Title
                _buildHeader(),
                
                const SizedBox(height: AppDimensions.sectionSpacing * 2),
                
                // Login Form
                _buildLoginForm(),
                
                const SizedBox(height: AppDimensions.sectionSpacing),
                
                // Additional Options
                _buildAdditionalOptions(),
                
                const SizedBox(height: AppDimensions.sectionSpacing),
                
                // Staff Registration Link
                _buildStaffRegistrationLink(),
                
                const SizedBox(height: AppDimensions.sectionSpacing),
                
                // Temporary Navigation Buttons (Dev Only)
                _buildTemporaryNavigationButtons(),
              ],
            ),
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
            borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowMedium,
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
            child: Image.asset(
              'assets/images/Logo.png',
              width: 120,
              height: 120,
              fit: BoxFit.cover,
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
            color: AppColors.evergreen,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildLoginForm() {
    return AppCard(
      padding: const EdgeInsets.all(AppDimensions.cardPadding * 1.5),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Sign In',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.evergreen,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: AppDimensions.componentSpacing),
            
            // Email Field
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email Address',
                hintText: 'Enter your email',
                prefixIcon: Icon(Icons.email_outlined),
              ),
              validator: ValidationUtils.validateEmail,
              enabled: !_isLoading,
            ),
            
            const SizedBox(height: AppDimensions.componentSpacing),
            
            // Password Field
            TextFormField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                labelText: 'Password',
                hintText: 'Enter your password',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
              ),
              validator: (value) => ValidationUtils.validateRequired(value, 'Password'),
              enabled: !_isLoading,
            ),
            
            const SizedBox(height: AppDimensions.elementSpacing),
            
            // Forgot Password Link
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _isLoading ? null : _handleForgotPassword,
                child: Text(
                  'Forgot Password?',
                  style: TextStyle(
                    color: AppColors.turfGreen,
                    fontSize: AppTypography.fontSizeBodySm,
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: AppDimensions.componentSpacing),
            
            // Login Button
            AppButton(
              text: 'Sign In',
              onPressed: _handleLogin,
              isLoading: _isLoading,
              width: double.infinity,
              height: AppDimensions.buttonHeightLg,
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
            const Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.componentSpacing),
              child: Text(
                'New Business?',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.statusOffline,
                ),
              ),
            ),
            const Expanded(child: Divider()),
          ],
        ),
        
        const SizedBox(height: AppDimensions.componentSpacing),
        
        // Owner Registration Button
        AppButton(
          text: 'Register Your Restaurant',
          onPressed: _isLoading ? null : _handleOwnerRegistration,
          type: ButtonType.secondary,
          width: double.infinity,
          icon: Icons.business,
        ),
      ],
    );
  }

  Widget _buildStaffRegistrationLink() {
    return AppCard(
      backgroundColor: AppColors.surfaceSecondary,
      padding: const EdgeInsets.all(AppDimensions.componentSpacing),
      child: Column(
        children: [
          const Icon(
            Icons.people_outline,
            size: AppDimensions.iconLg,
            color: AppColors.merchantInfo,
          ),
          
          const SizedBox(height: AppDimensions.elementSpacing),
          
          Text(
            'Restaurant Staff Member?',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.evergreen,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppDimensions.elementSpacing / 2),
          
          Text(
            'Ask your manager for an invite code to create your account',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.statusOffline,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppDimensions.componentSpacing),
          
          AppButton(
            text: 'Join with Invite Code',
            onPressed: _isLoading ? null : _handleStaffRegistration,
            type: ButtonType.text,
            icon: Icons.how_to_reg_outlined,
          ),
        ],
      ),
    );
  }

  Widget _buildTemporaryNavigationButtons() {
    return AppCard(
      backgroundColor: AppColors.surfaceSecondary,
      padding: const EdgeInsets.all(AppDimensions.componentSpacing),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.developer_mode,
                color: AppColors.statusActive,
                size: AppDimensions.iconMd,
              ),
              const SizedBox(width: AppDimensions.elementSpacing),
              Text(
                'Development Navigation',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.semiBold,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.componentSpacing),
          
          // Role Selection for Demo
          Container(
            padding: const EdgeInsets.all(AppDimensions.containerPadding),
            decoration: BoxDecoration(
              color: AppColors.turfGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
            ),
            child: Column(
              children: [
                Text(
                  'Demo Navigation - Select Role',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.evergreen,
                    fontWeight: AppTypography.semiBold,
                  ),
                ),
                const SizedBox(height: AppDimensions.componentSpacing),
                
                // Owner Access
                SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    text: 'Enter as Owner',
                    onPressed: () => _navigateToMainApp(UserRole.owner),
                    type: ButtonType.primary,
                    icon: Icons.admin_panel_settings,
                  ),
                ),
                
                const SizedBox(height: AppDimensions.elementSpacing),
                
                // Staff Access
                SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    text: 'Enter as Staff',
                    onPressed: () => _navigateToMainApp(UserRole.staff),
                    type: ButtonType.secondary,
                    icon: Icons.work,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleForgotPassword() {
    // TODO: Navigate to forgot password screen
    AppUtils.showSnackBar(
      context,
      'Forgot password feature coming soon',
    );
  }

  void _handleOwnerRegistration() {
    // TODO: Navigate to owner registration screen
    AppUtils.showSnackBar(
      context,
      'Owner registration feature coming soon',
    );
  }

  void _handleStaffRegistration() {
    // TODO: Navigate to staff registration screen
    AppUtils.showSnackBar(
      context,
      'Staff registration feature coming soon',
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