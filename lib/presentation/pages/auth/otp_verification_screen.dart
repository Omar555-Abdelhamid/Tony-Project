import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mat_app/presentation/pages/auth/reset_password_screen.dart';

class OTPVerificationScreen extends StatefulWidget {
  final String email;
  
  const OTPVerificationScreen({super.key, required this.email});

  @override
  State<OTPVerificationScreen> createState() => _OTPVerificationScreenState();
}

class _OTPVerificationScreenState extends State<OTPVerificationScreen> {
  final List<TextEditingController> _codeControllers = List.generate(
    6, // تغيير إلى 6 أرقام
    (index) => TextEditingController(),
  );

  bool _isLoading = false;

  // تعريف الألوان
  static const Color _lightGreen = Color(0xFFE8F5E9);
  static const Color _mediumGreen = Color(0xFF66BB6A);
  static const Color _borderColor = Color(0xFFD3D3D3);
  static const Color _buttonColor = Colors.black;

  // مؤشرات التصفح
  static const Color _activeIndicatorColor = Color(0xFF4CAF50);
  static const Color _inactiveIndicatorColor = Color(0xFFE0E0E0);

  final int _currentStep = 1; // الخطوة الثانية في العملية
  final int _totalSteps = 3;

  // *** دالة بناء المؤشر ***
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

  // *** دالة التحقق من الكود ***
  void _verifyCode() {
    String code = _codeControllers.map((controller) => controller.text).join();

    if (code.length != 6) {
      _showError('Please enter the complete 6-digit code');
      return;
    }

    setState(() => _isLoading = true);

    // محاكاة التحقق من الكود
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      
      setState(() => _isLoading = false);
      
      // الانتقال لصفحة الباسورد الجديد
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResetPasswordScreen(email: widget.email, verificationCode: code),
        ),
      );
    });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _resendCode() {
    // محاكاة إعادة إرسال الكود
    _showSuccess('Verification code sent to ${widget.email}');
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double totalSpacing = 48 + 40; // 24*2 padding + 8*5 spacing
    final double codeFieldWidth = (screenWidth - totalSpacing) / 6;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // مؤشرات التصفح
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

              // أيقونة القفل
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: _lightGreen,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.sms_outlined,
                    size: 40,
                    color: _mediumGreen,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // عنوان الشاشة
              const Center(
                child: Text(
                  'Verification Code',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // الوصف
              Center(
                child: Text(
                  'Enter the 6-digit code sent to\n${widget.email}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 50),

              // حقل الكود
              const Text(
                'Verification Code',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),

              // 6 حقول للكود
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  6,
                  (index) => SizedBox(
                    width: codeFieldWidth,
                    child: TextField(
                      controller: _codeControllers[index],
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        counterText: '',
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 15.0,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: _borderColor,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: _buttonColor,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: _borderColor,
                            width: 2,
                          ),
                        ),
                      ),
                      onChanged: (value) {
                        if (value.length == 1 && index < 5) {
                          FocusScope.of(context).nextFocus();
                        } else if (value.isEmpty && index > 0) {
                          FocusScope.of(context).previousFocus();
                        }
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // إعادة إرسال الكود
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: _resendCode,
                  child: Text(
                    'Resend Code',
                    style: TextStyle(
                      color: Colors.blue.shade600,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 60),

              // زر التحقق
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _verifyCode,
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
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.verified_outlined, color: Colors.white, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Verify Code',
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
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    for (var controller in _codeControllers) {
      controller.dispose();
    }
    super.dispose();
  }
}