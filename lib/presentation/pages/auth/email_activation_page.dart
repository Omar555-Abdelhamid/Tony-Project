import 'package:flutter/material.dart';
import 'package:mat_app/presentation/pages/auth/complete_profile_page.dart';
import 'package:mat_app/core/widgets/widgets.dart';
import 'package:mat_app/presentation/pages/auth/register_page.dart';


class EmailActivationPage extends StatefulWidget {
  final String email;

  const EmailActivationPage({super.key, required this.email});

  @override
  _EmailActivationPageState createState() => _EmailActivationPageState();
}

class _EmailActivationPageState extends State<EmailActivationPage> {
  final List<TextEditingController> _controllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());
  bool _isLoading = false;
  int _countdown = 60;

  @override
  void initState() {
    super.initState();
    _startCountdown();

    for (int i = 0; i < _controllers.length; i++) {
      _controllers[i].addListener(() {
        if (_controllers[i].text.isNotEmpty && i < _controllers.length - 1) {
          _focusNodes[i + 1].requestFocus();
        }
      });
    }
  }

  void _startCountdown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _countdown > 0) {
        setState(() {
          _countdown--;
        });
        _startCountdown();
      }
    });
  }

  void _verifyCode() async {
    String code = _controllers.map((controller) => controller.text).join();

    if (code.length == 6) {
      setState(() {
        _isLoading = true;
      });

      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;

      // Show success dialog
      _showSuccessDialog();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please enter the complete 6-digit code'),
          backgroundColor: const Color(0xFFF06C6C), // Error Color
        ),
      );
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFF9F9F9), // Off White
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle,
              color: Color(0xFF8FD694), // Success Color
              size: 60,
            ),
            const SizedBox(height: 16),
            const Text(
              'Success',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111111), // Text Dark
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Account created! Please verify your email.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF666666), // Text Light
              ),
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: 'Continue',
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CompleteProfileScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _resendCode() {
    if (_countdown == 0) {
      setState(() {
        _countdown = 60;
      });
      _startCountdown();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Verification code sent!'),
          backgroundColor: const Color(0xFF8FD694), // Success Color
        ),
      );
    }
  }

  void _navigateBackToRegister() {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => const RegisterPage(),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: _navigateBackToRegister, // بدلاً من Navigator.pop(context)
                icon: const Icon(Icons.arrow_back),
              ),
              const SizedBox(height: 20),
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.08),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.mail_outline,
                        size: 60,
                        color: Colors.green,
                      ),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      'Verify Your Email',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111111), // Text Dark
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Enter the 6-digit code sent to your email\n${widget.email}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF666666), // Text Light
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // Code Input Fields
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (index) {
                  return SizedBox(
                    width: 50,
                    child: TextField(
                      controller: _controllers[index],
                      focusNode: _focusNodes[index],
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      style: const TextStyle(
                        color: Color(0xFF111111), // Text Dark
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        filled: true,
                        fillColor: const Color(0xFFF9F9F9), // Off White
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xFFCCE3D0),
                          ), // Soft Green Border
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xFF222222),
                          ), // Soft Black Accent
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xFFCCE3D0),
                          ), // Soft Green Border
                        ),
                      ),
                      onChanged: (value) {
                        if (value.isNotEmpty && index < 5) {
                          _focusNodes[index + 1].requestFocus();
                        } else if (value.isEmpty && index > 0) {
                          _focusNodes[index - 1].requestFocus();
                        }
                      },
                    ),
                  );
                }),
              ),
              const SizedBox(height: 40),

              // Verify Button
              CustomButton(
                text: 'Verify',
                onPressed: _verifyCode,
                isLoading: _isLoading,
              ),
              const SizedBox(height: 24),

              // Resend Code
              Center(
                child: Column(
                  children: [
                    const Text(
                      "Didn't receive the code?",
                      style: TextStyle(
                        color: Color(0xFF666666), // Text Light
                      ),
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: _resendCode,
                      child: Text(
                        _countdown > 0
                            ? 'Resend in ${_countdown}s'
                            : 'Resend Code',
                        style: TextStyle(
                          color: _countdown > 0
                              ? const Color(0xFF666666) // Text Light
                              : const Color(0xFF222222), // Soft Black Accent
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
