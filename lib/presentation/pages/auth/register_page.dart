import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // أضف هذا السطر
import 'package:mat_app/presentation/pages/auth/email_activation_page.dart';
import 'package:mat_app/core/widgets/widgets.dart';
import 'package:mat_app/presentation/pages/auth/login_page.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _studentIdController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _showPassword = false;
  bool _isLoading = false;
  File? _idCardImage;
  final ImagePicker _picker = ImagePicker();

  // متغيرات لتتبع حالة التحقق من الصحة
  bool _isFullNameValid = true;
  bool _isUsernameValid = true;
  bool _isEmailValid = true;
  bool _isStudentIdValid = true;
  bool _isPasswordValid = true;
  bool _isConfirmPasswordValid = true;
  bool _isIdCardValid = true;

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 600,
        imageQuality: 80,
      );
      
      if (image != null) {
        setState(() {
          _idCardImage = File(image.path);
          _isIdCardValid = true;
        });
      }
    } catch (e) {
      _showMsg('Failed to pick image: $e');
    }
  }

  void _register() async {
    if (_validateForm()) {
      setState(() => _isLoading = true);

      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              EmailActivationPage(email: _emailController.text),
        ),
      );
    }
  }

  bool _validateForm() {
    bool isValid = true;

    // التحقق من الاسم الكامل
    if (_fullNameController.text.isEmpty) {
      setState(() => _isFullNameValid = false);
      isValid = false;
    } else if (!RegExp(r'^[a-zA-Z\u0600-\u06FF\s]+$').hasMatch(_fullNameController.text)) {
      setState(() => _isFullNameValid = false);
      _showMsg('Full name should contain only letters and spaces');
      isValid = false;
    } else {
      setState(() => _isFullNameValid = true);
    }

    // التحقق من اسم المستخدم
    if (_usernameController.text.isEmpty) {
      setState(() => _isUsernameValid = false);
      isValid = false;
    } else if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(_usernameController.text)) {
      setState(() => _isUsernameValid = false);
      _showMsg('Username should contain only letters, numbers and underscore');
      isValid = false;
    } else if (!RegExp(r'^[a-zA-Z]').hasMatch(_usernameController.text)) {
      setState(() => _isUsernameValid = false);
      _showMsg('Username should start with a letter');
      isValid = false;
    } else {
      setState(() => _isUsernameValid = true);
    }

    // التحقق من البريد الإلكتروني
    if (_emailController.text.isEmpty) {
      setState(() => _isEmailValid = false);
      isValid = false;
    } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(_emailController.text)) {
      setState(() => _isEmailValid = false);
      _showMsg('Please enter a valid email');
      isValid = false;
    } else {
      setState(() => _isEmailValid = true);
    }

    // التحقق من رقم الطالب
    if (_studentIdController.text.isEmpty) {
      setState(() => _isStudentIdValid = false);
      isValid = false;
    } else if (!RegExp(r'^[0-9]+$').hasMatch(_studentIdController.text)) {
      setState(() => _isStudentIdValid = false);
      _showMsg('Student ID should contain only numbers');
      isValid = false;
    } else {
      setState(() => _isStudentIdValid = true);
    }

    // التحقق من كلمة المرور
    if (_passwordController.text.isEmpty) {
      setState(() => _isPasswordValid = false);
      isValid = false;
    } else if (_passwordController.text.length < 8) {
      setState(() => _isPasswordValid = false);
      _showMsg('Password must be at least 8 characters');
      isValid = false;
    } else {
      setState(() => _isPasswordValid = true);
    }

    // التحقق من تأكيد كلمة المرور
    if (_confirmPasswordController.text.isEmpty) {
      setState(() => _isConfirmPasswordValid = false);
      isValid = false;
    } else if (_passwordController.text != _confirmPasswordController.text) {
      setState(() => _isConfirmPasswordValid = false);
      _showMsg('Passwords do not match');
      isValid = false;
    } else {
      setState(() => _isConfirmPasswordValid = true);
    }

    // التحقق من صورة الكارنيه
    if (_idCardImage == null) {
      setState(() => _isIdCardValid = false);
      _showMsg('Please upload your ID card photo');
      isValid = false;
    } else {
      setState(() => _isIdCardValid = true);
    }

    return isValid;
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg), 
        backgroundColor: const Color(0xFFF06C6C),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _navigateToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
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
                  child: Icon(
                    Icons.school_outlined,
                    size: 45,
                    color: Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// 🔹 TITLE (CENTER)
              Center(
                child: Text(
                  'Create Account',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111111),
                  ),
                ),
              ),
              const SizedBox(height: 6),

              /// 🔹 SUBTITLE (CENTER)
              Center(
                child: Text(
                  'Join UniConnect today',
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                ),
              ),

              const SizedBox(height: 32),

              /// 🔹 FULL NAME
              _buildLabel("Full Name"),
              CustomTextField(
                controller: _fullNameController,
                hintText: 'John Doe',
                prefixIcon: Icons.person,
                borderColor: _isFullNameValid ? const Color(0xFFD9E7DB) : Colors.red, inputFormatters: [],
              ),
              const SizedBox(height: 16),

              /// 🔹 USERNAME
              _buildLabel("Username"),
              CustomTextField(
                controller: _usernameController,
                hintText: 'johndoe123',
                prefixIcon: Icons.alternate_email,
                borderColor: _isUsernameValid ? const Color(0xFFD9E7DB) : Colors.red, inputFormatters: [],
              ),
              const SizedBox(height: 16),

              /// 🔹 STUDENT ID
              _buildLabel("Student ID"),
              CustomTextField(
                controller: _studentIdController,
                hintText: '20230012345',
                prefixIcon: Icons.badge,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                borderColor: _isStudentIdValid ? const Color(0xFFD9E7DB) : Colors.red,
              ),
              const SizedBox(height: 16),

              /// 🔹 EMAIL
              _buildLabel("Email"),
              CustomTextField(
                controller: _emailController,
                hintText: 'john@example.com',
                prefixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                borderColor: _isEmailValid ? const Color(0xFFD9E7DB) : Colors.red, inputFormatters: [],
              ),
              const SizedBox(height: 24),

              /// 🔹 ID CARD UPLOAD
              _buildLabel("ID Card Photo"),
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  width: double.infinity,
                  height: 120,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _isIdCardValid ? const Color(0xFFD9E7DB) : Colors.red,
                      width: 1.4,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.grey.shade50,
                  ),
                  child: _idCardImage == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.cloud_upload, size: 40, color: Colors.grey),
                            SizedBox(height: 8),
                            Text(
                              'Tap to upload ID card photo',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        )
                      : Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: Image.file(
                                _idCardImage!,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              ),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.black54,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 16),

              /// 🔹 PASSWORD
              _buildLabel("Password"),
              CustomTextField(
                controller: _passwordController,
                hintText: '••••••••',
                prefixIcon: Icons.lock,
                obscureText: !_showPassword,
                borderColor: _isPasswordValid ? const Color(0xFFD9E7DB) : Colors.red, inputFormatters: [],
              ),
              const SizedBox(height: 16),

              /// 🔹 CONFIRM PASSWORD
              _buildLabel("Confirm Password"),
              CustomTextField(
                controller: _confirmPasswordController,
                hintText: '••••••••',
                prefixIcon: Icons.lock,
                obscureText: !_showPassword,
                borderColor: _isConfirmPasswordValid ? const Color(0xFFD9E7DB) : Colors.red, inputFormatters: [],
              ),
              const SizedBox(height: 16),

              /// 🔹 SHOW PASSWORD CHECKBOX
              Row(
                children: [
                  Checkbox(
                    value: _showPassword,
                    onChanged: (value) =>
                        setState(() => _showPassword = value!),
                    activeColor: const Color(0xFF333333),
                  ),
                  const Text('Show Password'),
                ],
              ),

              const SizedBox(height: 32),

              /// 🔹 REGISTER BUTTON
              CustomButton(
                text: 'Register',
                onPressed: _register,
                isLoading: _isLoading,
              ),

              const SizedBox(height: 24),

              /// 🔹 LOGIN LINK
              Center(
                child: GestureDetector(
                  onTap: _navigateToLogin,
                  child: const Text(
                    'Already have an account? Login',
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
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

  /// Label Widget (Reusable)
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