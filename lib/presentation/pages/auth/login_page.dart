import 'package:flutter/material.dart';
import 'package:mat_app/core/widgets/widgets.dart';
import 'package:mat_app/presentation/pages/auth/register_page.dart';
// import '../../../../ignore/home_dashboard_page.dart';
import '../home/home_dashborad_page.dart';
import 'package:mat_app/presentation/pages/auth/forgot_password_page.dart';
import 'package:mat_app/presentation/pages/admin/admin_dashboard_screen.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _showPassword = false;
  bool _isLoading = false;
  String _errorMessage = '';

  void _login() async {
    if (_usernameController.text.isEmpty || _passwordController.text.isEmpty) {
      setState(() {
        _errorMessage = 'Please fill all fields';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // ✅ التحقق من بيانات الإدمن (case sensitive)
    if (_usernameController.text == 'admin' && 
        _passwordController.text == 'admin') {
      // الانتقال لوحة تحكم الإدمن
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const AdminDashboardScreen(),
        ),
      );
    } 
    // ✅ التحقق من بيانات المستخدم العادي (case sensitive)
    else if (_usernameController.text == 'user' && 
             _passwordController.text == 'user') {
      // الانتقال للصفحة الرئيسية العادية
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomePage(),
        ),
      );
    }
    // ❌ بيانات خاطئة
    else {
      setState(() {
        _errorMessage = 'Check your username and password';
      });
    }

    setState(() => _isLoading = false);
  }

  void _navigateToForgotPassword() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ForgotPasswordScreen(),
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
              const SizedBox(height: 30),

              /// 🔹 HEADER ICON (Graduation Cap)
              Center(
                child: Container(
                  height: 90,
                  width: 90,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.school_outlined,
                    size: 45,
                    color: Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// 🔹 TITLE
              const Center(
                child: Text(
                  'Welcome Back',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111111),
                  ),
                ),
              ),

              const SizedBox(height: 6),

              /// 🔹 SUBTITLE
              Center(
                child: Text(
                  'Login to your account',
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                ),
              ),

              const SizedBox(height: 32),

              /// 🔹 Username
              _buildLabel("Email"),
              CustomTextField(
                controller: _usernameController,
                hintText: 'example@student.aast.edy',
                prefixIcon: Icons.person, 
                inputFormatters: [],
              ),
              const SizedBox(height: 16),

              /// 🔹 Password
              _buildLabel("Password"),
              CustomTextField(
                controller: _passwordController,
                hintText: '••••••••',
                prefixIcon: Icons.lock,
                obscureText: !_showPassword, 
                inputFormatters: [],
              ),
              const SizedBox(height: 16),

              /// 🔹 Show Password + Forgot Password
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: _showPassword,
                        onChanged: (value) =>
                            setState(() => _showPassword = value!),
                        activeColor: const Color(0xFF333333),
                      ),
                      const Text(
                        'Show Password',
                        style: TextStyle(color: Color(0xFF111111)),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: _navigateToForgotPassword,
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: Color(0xFF222222),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              /// 🔹 LOGIN BUTTON
              CustomButton(
                text: 'Login',
                onPressed: _login,
                isLoading: _isLoading,
              ),
              const SizedBox(height: 24),

              /// 🔹 REGISTER LINK
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RegisterPage(),
                      ),
                    );
                  },
                  child: const Text(
                    "Don't have an account? Create an account",
                    style: TextStyle(
                      color: Color(0xFF222222),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              /// 🔹 ERROR MESSAGE
              if (_errorMessage.isNotEmpty) ...[
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    _errorMessage,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Label Widget
  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 15,
          color: Color(0xFF111111),
        ),
      ),
    );
  }
}