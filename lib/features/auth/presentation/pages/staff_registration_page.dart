import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/providers/supabase_providers.dart';
import '../../../../shared/widgets/common_widgets.dart';
import '../../../../core/utils/app_utils.dart';
import 'login_page.dart';

/// Staff registration page with invite code verification
class StaffRegistrationPage extends ConsumerStatefulWidget {
  const StaffRegistrationPage({super.key});

  @override
  ConsumerState<StaffRegistrationPage> createState() => _StaffRegistrationPageState();
}

class _StaffRegistrationPageState extends ConsumerState<StaffRegistrationPage> {
  int _currentStep = 0; // 0 = Enter Code, 1 = Create Account
  bool _isLoading = false;

  // Step 1: Invite Code
  final List<TextEditingController> _codeControllers = List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _codeFocusNodes = List.generate(6, (_) => FocusNode());
  String? _verifiedInviteCode;
  Map<String, dynamic>? _inviteData;

  // Step 2: Account Creation
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    for (var controller in _codeControllers) {
      controller.dispose();
    }
    for (var node in _codeFocusNodes) {
      node.dispose();
    }
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String _getInviteCode() {
    return _codeControllers.map((c) => c.text).join('');
  }

  Future<void> _verifyInviteCode() async {
    final code = _getInviteCode();
    
    if (code.length != 6) {
      AppUtils.showSnackBar(
        context,
        'Please enter the complete 6-digit invite code',
        isError: true,
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final supabaseService = ref.read(supabaseServiceProvider);
      
      // Use the code directly (6-character alphanumeric, no formatting needed)
      final inviteCode = code.toUpperCase();
      
      print('DEBUG: Searching for invite code: $inviteCode');
      
      // Verify invite code
      final invite = await supabaseService.getStaffInviteByCode(inviteCode);
      
      print('DEBUG: Invite found: ${invite != null}');
      if (invite != null) {
        print('DEBUG: Invite details - isValid: ${invite.isValid}, expires: ${invite.expiresAt}');
      }
      
      if (invite == null) {
        throw Exception('Invalid invite code');
      }
      
      if (!invite.isValid) {
        throw Exception('This invite code has expired or has already been used');
      }

      // Get restaurant details
      final restaurant = await supabaseService.getRestaurantById(invite.restaurantId);
      
      if (restaurant == null) {
        throw Exception('Restaurant not found');
      }

      setState(() {
        _verifiedInviteCode = inviteCode;
        _inviteData = {
          'invite': invite.toJson(),
          'restaurant': restaurant.toJson(),
        };
        _currentStep = 1;
      });

      AppUtils.showSnackBar(
        context,
        'Invite code verified successfully!',
        isError: false,
      );
    } catch (error) {
      AppUtils.showSnackBar(
        context,
        error.toString().replaceAll('Exception: ', ''),
        isError: true,
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _createAccount() async {
    if (!_formKey.currentState!.validate()) return;

    if (_verifiedInviteCode == null) {
      AppUtils.showSnackBar(
        context,
        'Please verify your invite code first',
        isError: true,
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final supabaseService = ref.read(supabaseServiceProvider);
      
      // Split full name into first and last name
      final nameParts = _fullNameController.text.trim().split(' ');
      final firstName = nameParts.first;
      final lastName = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';

      // Register staff with invite code
      await supabaseService.registerStaff(
        inviteCode: _verifiedInviteCode!,
        email: _emailController.text.trim(),
        password: _passwordController.text,
        firstName: firstName,
        lastName: lastName,
        phoneNumber: _phoneController.text.trim().isEmpty 
            ? null 
            : _phoneController.text.trim(),
      );

      if (mounted) {
        _showSuccessDialog();
      }
    } catch (error) {
      if (mounted) {
        // Extract meaningful error message
        String errorMessage = error.toString();
        
        // Handle Supabase Auth exceptions
        if (errorMessage.contains('email_address_invalid')) {
          errorMessage = 'This email address is already registered. Please use a different email or contact support.';
        } else if (errorMessage.contains('already registered')) {
          errorMessage = 'This email is already in use. Please try logging in instead.';
        } else {
          // Clean up generic error messages
          errorMessage = errorMessage
              .replaceAll('Exception: ', '')
              .replaceAll('AuthApiException(message: ', '')
              .replaceAll(', statusCode:', '\nError code:')
              .replaceAll(', code:', '\nCode:')
              .replaceAll(')', '');
        }
        
        AppUtils.showSnackBar(
          context,
          errorMessage,
          isError: true,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.check_circle, color: AppColors.turfGreen, size: 32),
            const SizedBox(width: 12),
            const Expanded(child: Text('Account Created')),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your staff account has been created successfully!',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 12),
            Text(
              'You can now sign in with your email and password.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.turfGreen,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Go to Sign In',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: AppTypography.semiBold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _useDifferentCode() {
    setState(() {
      _currentStep = 0;
      _verifiedInviteCode = null;
      _inviteData = null;
      for (var controller in _codeControllers) {
        controller.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back to Login Button
                InkWell(
                  onTap: () => Navigator.pop(context),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.arrow_back, color: AppColors.turfGreen, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Back to Login',
                        style: TextStyle(
                          color: AppColors.turfGreen,
                          fontSize: 14,
                          fontWeight: AppTypography.medium,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Logo
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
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
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: AppColors.turfGreen,
                                alignment: Alignment.center,
                                child: const Icon(
                                  Icons.restaurant,
                                  color: Colors.white,
                                  size: 40,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'GoTawi',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: AppTypography.bold,
                          color: AppColors.turfGreen,
                        ),
                      ),
                      Text(
                        'Go Now, Go Fast',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // Title
                Center(
                  child: Column(
                    children: [
                      Text(
                        'Join Your Team',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: AppTypography.bold,
                          color: AppColors.evergreen,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Enter your invite code to get started',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // Progress Indicator
                Row(
                  children: [
                    Expanded(
                      child: _buildStepIndicator(
                        stepNumber: 1,
                        label: 'Invite Code',
                        isActive: _currentStep == 0,
                        isCompleted: _currentStep > 0,
                      ),
                    ),
                    Container(
                      height: 2,
                      width: 40,
                      color: _currentStep > 0 ? AppColors.turfGreen : Colors.grey[300],
                    ),
                    Expanded(
                      child: _buildStepIndicator(
                        stepNumber: 2,
                        label: 'Your Info',
                        isActive: _currentStep == 1,
                        isCompleted: false,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                // Content based on current step
                if (_currentStep == 0) _buildInviteCodeStep(),
                if (_currentStep == 1) _buildAccountCreationStep(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepIndicator({
    required int stepNumber,
    required String label,
    required bool isActive,
    required bool isCompleted,
  }) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isCompleted 
                ? AppColors.turfGreen 
                : isActive 
                    ? AppColors.turfGreen 
                    : Colors.grey[300],
            shape: BoxShape.circle,
          ),
          child: Center(
            child: isCompleted
                ? const Icon(Icons.check, color: Colors.white, size: 20)
                : Text(
                    stepNumber.toString(),
                    style: TextStyle(
                      color: isActive ? Colors.white : Colors.grey[600],
                      fontWeight: AppTypography.bold,
                      fontSize: 16,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isActive ? AppColors.turfGreen : Colors.grey[600],
            fontWeight: isActive ? AppTypography.semiBold : AppTypography.regular,
          ),
        ),
      ],
    );
  }

  Widget _buildInviteCodeStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Enter Invite Code',
          style: TextStyle(
            fontSize: 20,
            fontWeight: AppTypography.bold,
            color: AppColors.evergreen,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Ask your manager for your unique 6-digit invite code',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 32),

        // Invite Code Label
        Text(
          'Invite Code',
          style: TextStyle(
            fontSize: 14,
            fontWeight: AppTypography.semiBold,
            color: AppColors.evergreen,
          ),
        ),
        const SizedBox(height: 12),

        // Code Input Boxes
        Focus(
          onKeyEvent: (node, event) {
            // Handle backspace on empty field
            if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.backspace) {
              final currentIndex = _codeFocusNodes.indexWhere((node) => node.hasFocus);
              if (currentIndex > 0 && _codeControllers[currentIndex].text.isEmpty) {
                _codeFocusNodes[currentIndex - 1].requestFocus();
                return KeyEventResult.handled;
              }
            }
            return KeyEventResult.ignored;
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(6, (index) {
              return Container(
                margin: EdgeInsets.only(
                  right: index == 2 ? 16 : (index == 5 ? 0 : 8),
                  left: index == 3 ? 8 : 0,
                ),
                child: SizedBox(
                  width: 50,
                  height: 60,
                  child: RawKeyboardListener(
                    focusNode: FocusNode(),
                    onKey: (event) {
                      // Detect Ctrl+V or Cmd+V paste
                      if (event is RawKeyDownEvent && 
                          (event.isControlPressed || event.isMetaPressed) && 
                          event.logicalKey == LogicalKeyboardKey.keyV) {
                        // Handle paste from clipboard
                        Clipboard.getData('text/plain').then((data) {
                          if (data?.text != null) {
                            final pastedText = data!.text!.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
                            
                            // Clear all fields
                            for (var i = 0; i < 6; i++) {
                              _codeControllers[i].clear();
                            }
                            
                            // Fill fields with pasted characters
                            for (var i = 0; i < pastedText.length && i < 6; i++) {
                              _codeControllers[i].text = pastedText[i];
                            }
                            
                            // Focus on the last filled field
                            final nextFocusIndex = pastedText.length < 6 ? pastedText.length : 5;
                            _codeFocusNodes[nextFocusIndex].requestFocus();
                          }
                        });
                      }
                    },
                    child: TextField(
                      controller: _codeControllers[index],
                      focusNode: _codeFocusNodes[index],
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      keyboardType: TextInputType.text,
                      textCapitalization: TextCapitalization.characters,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: AppTypography.bold,
                        color: AppColors.evergreen,
                        fontFamily: 'monospace',
                        letterSpacing: 0,
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey[300]!),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey[300]!),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: AppColors.turfGreen, width: 2),
                        ),
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                      ],
                      onChanged: (value) {
                        if (value.isEmpty) {
                          return; // Handled by Focus onKeyEvent
                        } else if (value.length == 1) {
                          // Single character: move to next
                          if (index < 5) {
                            _codeFocusNodes[index + 1].requestFocus();
                          }
                        }
                      },
                      onTap: () {
                        _codeControllers[index].selection = TextSelection.fromPosition(
                          TextPosition(offset: _codeControllers[index].text.length),
                        );
                      },
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Text(
            '6-character alphanumeric code',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[500],
            ),
          ),
        ),
        const SizedBox(height: 32),

        // Verify Button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _isLoading ? null : _verifyInviteCode,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.turfGreen,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: _isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.check_circle_outline, color: Colors.white, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Verify Code',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: AppTypography.semiBold,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 24),

        // Help Text
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Row(
            children: [
              Icon(Icons.info_outline, color: AppColors.turfGreen, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Don't have a code?",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: AppTypography.semiBold,
                        color: AppColors.evergreen,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Contact your restaurant manager to receive an invite code.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),

        // Sign In Link
        Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Already have an account? ',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              InkWell(
                onTap: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                ),
                child: Text(
                  'Sign In',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.turfGreen,
                    fontWeight: AppTypography.semiBold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAccountCreationStep() {
    final restaurantName = _inviteData?['restaurant']?['restaurant_name'] ?? 'Restaurant';
    
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Restaurant Info Box
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.turfGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.turfGreen.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.turfGreen,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.restaurant, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        restaurantName,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: AppTypography.bold,
                          color: AppColors.evergreen,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Joining as: Staff Member',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.turfGreen,
                          fontWeight: AppTypography.medium,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          Text(
            'Create Your Account',
            style: TextStyle(
              fontSize: 20,
              fontWeight: AppTypography.bold,
              color: AppColors.evergreen,
            ),
          ),
          const SizedBox(height: 24),

          // Full Name
          Text(
            'Full Name',
            style: TextStyle(
              fontSize: 14,
              fontWeight: AppTypography.semiBold,
              color: AppColors.evergreen,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _fullNameController,
            decoration: InputDecoration(
              hintText: 'Enter your full name',
              prefixIcon: Icon(Icons.person_outline, color: Colors.grey[600]),
              filled: true,
              fillColor: Colors.grey[50],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.turfGreen, width: 2),
              ),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your full name';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),

          // Email Address
          Text(
            'Email Address',
            style: TextStyle(
              fontSize: 14,
              fontWeight: AppTypography.semiBold,
              color: AppColors.evergreen,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hintText: 'Enter your email',
              prefixIcon: Icon(Icons.email_outlined, color: Colors.grey[600]),
              filled: true,
              fillColor: Colors.grey[50],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.turfGreen, width: 2),
              ),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your email';
              }
              if (!ValidationUtils.isValidEmail(value)) {
                return 'Please enter a valid email';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),

          // Phone Number
          Text(
            'Phone Number',
            style: TextStyle(
              fontSize: 14,
              fontWeight: AppTypography.semiBold,
              color: AppColors.evergreen,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              hintText: 'e.g. 09123456789',
              prefixIcon: Icon(Icons.phone_outlined, color: Colors.grey[600]),
              filled: true,
              fillColor: Colors.grey[50],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.turfGreen, width: 2),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Password
          Text(
            'Password',
            style: TextStyle(
              fontSize: 14,
              fontWeight: AppTypography.semiBold,
              color: AppColors.evergreen,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            decoration: InputDecoration(
              hintText: 'Create a password',
              prefixIcon: Icon(Icons.lock_outline, color: Colors.grey[600]),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  color: Colors.grey[600],
                ),
                onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
              ),
              filled: true,
              fillColor: Colors.grey[50],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.turfGreen, width: 2),
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter a password';
              }
              if (value.length < 8) {
                return 'Password must be at least 8 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: 8),
          Text(
            'At least 8 characters',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 20),

          // Confirm Password
          Text(
            'Confirm Password',
            style: TextStyle(
              fontSize: 14,
              fontWeight: AppTypography.semiBold,
              color: AppColors.evergreen,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _confirmPasswordController,
            obscureText: _obscureConfirmPassword,
            decoration: InputDecoration(
              hintText: 'Confirm your password',
              prefixIcon: Icon(Icons.lock_outline, color: Colors.grey[600]),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscureConfirmPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  color: Colors.grey[600],
                ),
                onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
              ),
              filled: true,
              fillColor: Colors.grey[50],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.turfGreen, width: 2),
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please confirm your password';
              }
              if (value != _passwordController.text) {
                return 'Passwords do not match';
              }
              return null;
            },
          ),
          const SizedBox(height: 32),

          // Create Account Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _createAccount,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.turfGreen,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.person_add, color: Colors.white, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Create Account',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: AppTypography.semiBold,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 16),

          // Use Different Code Link
          Center(
            child: InkWell(
              onTap: _useDifferentCode,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.arrow_back, color: AppColors.turfGreen, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    'Use Different Code',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.turfGreen,
                      fontWeight: AppTypography.semiBold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
