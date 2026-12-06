import 'package:flutter/material.dart';
import 'package:mat_app/presentation/pages/auth/login_page.dart';

// يجب أن تكون كلاس شاشة تسجيل الدخول موجوداً للاستخدام
// import 'مسار/ملف/تسجيل/الدخول.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  // *** تعريفات الألوان والمؤشرات للخطوة الثالثة ***
  static const Color _lightGreen = Color(0xFFE8F5E9);
  static const Color _mediumGreen = Color(0xFF66BB6A);
  static const Color _activeIndicatorColor = Color(0xFF4CAF50); // Mint Green
  static const Color _inactiveIndicatorColor = Color(0xFFE0E0E0);
  final int _currentStep = 2; // الخطوة الثالثة
  final int _totalSteps = 3;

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
  // **********************************

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // *** مؤشرات التصفح (الخطوة 3 من 3) ***
              Padding(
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

              // **********************************
              const SizedBox(height: 50),

              // أيقونة النجاح الكبيرة
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: _lightGreen,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded, // أيقونة صح
                  size: 60,
                  color: _mediumGreen,
                ),
              ),
              const SizedBox(height: 32),

              // عنوان النجاح
              const Text(
                'Password Reset Successful!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),

              // وصف النجاح
              const Text(
                'Your password has been changed successfully.\nLogin with your new password.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 150),

              // زر العودة إلى تسجيل الدخول
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // العودة إلى شاشة تسجيل الدخول (وإغلاق جميع الشاشات السابقة)
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (context) =>
                            const LoginPage(), // استبدلي بهذا اسم كلاس صفحة تسجيل الدخول
                      ),
                      (Route<dynamic> route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Back to Login',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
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

// *** يجب أن تعرفي كلاس LoginScreen في مكان ما ليعمل هذا ***
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text("Login Screen")));
  }
}
