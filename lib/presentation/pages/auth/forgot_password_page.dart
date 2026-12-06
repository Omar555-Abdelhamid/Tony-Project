import 'package:flutter/material.dart';
import 'package:mat_app/presentation/pages/auth/otp_verification_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  // *** تعريفات الألوان المشتركة ***
  static const Color _lightGreen = Color(0xFFE8F5E9);
  static const Color _mediumGreen = Color(0xFF66BB6A);
  static const Color _borderColor = Color(0xFFD3D3D3);
  static const Color _buttonColor = Colors.black;

  // ألوان مؤشرات التصفح
  static const Color _activeIndicatorColor = Color(0xFF4CAF50);
  static const Color _inactiveIndicatorColor = Color(0xFFE0E0E0);

  // *** متغيرات حالة ***
  final int _currentStep = 0;
  final int _totalSteps = 3;
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;

  // *** دالة التحقق من صحة الإيميل ***
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  // *** دالة إرسال الكود ***
  void _sendResetCode() {
    final email = _emailController.text.trim();

    // التحقق من وجود الإيميل
    if (email.isEmpty) {
      _showErrorSnackBar('Please enter your email address');
      return;
    }

    // التحقق من صحة تنسيق الإيميل
    if (!_isValidEmail(email)) {
      _showErrorSnackBar('Please enter a valid email address');
      return;
    }

    // بدء التحميل
    setState(() => _isLoading = true);

    // محاكاة إرسال الكود (2 ثانية)
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      setState(() => _isLoading = false);

      // الانتقال لصفحة إعادة تعيين الباسورد
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => OTPVerificationScreen(email: email),
        ),
      );
    });
  }

  // *** دالة عرض رسالة الخطأ ***
  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Widget _buildPageIndicator(int index) {
    final bool isActive = index == _currentStep;

    return Container(
      width: 50,
      height: 4,
      decoration: BoxDecoration(
        color: isActive ? _activeIndicatorColor : _inactiveIndicatorColor,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // *** مؤشرات التصفح ***
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 20.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(_totalSteps, (index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: index == 0 ? 0 : 4.0,
                        ),
                        child: _buildPageIndicator(index),
                      );
                    }),
                  ),
                ),
              ),

              // 1. أيقونة القفل
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: _lightGreen,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.lock_open_outlined,
                    size: 40,
                    color: _mediumGreen,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // 2. عنوان الشاشة
              const Center(
                child: Text(
                  'Forgot Password',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // 3. الوصف
              const Center(
                child: Text(
                  'No worries! Enter your email and we\'ll\nsend you a reset code.',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 50),

              // 4. Email Label
              const Text(
                'Email Address',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),

              // 5. Email TextField
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  hintText: 'your.email@university.edu',
                  hintStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: _borderColor, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: _borderColor, width: 2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: _buttonColor, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 60),

              // 6. Send Reset Code Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _sendResetCode,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _buttonColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.email_outlined,
                              color: Colors.white,
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Send Reset Code',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 24),

              // 7. Login Link
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'Remember your password? ',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                        TextSpan(
                          text: 'Login here',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
