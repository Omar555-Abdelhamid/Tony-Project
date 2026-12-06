import 'package:flutter/material.dart';
import 'login_page.dart';
import 'register_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // List of onboarding pages data
  final List<Map<String, dynamic>> onboardingPages = [
    {
      'title': "It's easy to\nachieve your goals",
      'subtitle': "with this learning app",
      'icon': Icons.star,
      'motivation': "Dream big, study smart, achieve more.",
    },
    {
      'title': "Learn anything,\nanywhere, anytime",
      'subtitle': "your knowledge is your power",
      'icon': Icons.book,
      'motivation': "Every lesson is a step closer to your future.",
    },
    {
      'title': "Connect & grow\nwith your peers",
      'subtitle': "share knowledge, get help",
      'icon': Icons.group,
      'motivation': "Together, we learn, we grow, we succeed.",
    },
  ];

  void _navigateToRegister() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const RegisterPage(),
      ),
    );
  }

  void _navigateToLogin() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background shapes
          Align(
            alignment: Alignment.topLeft,
            child: Transform.rotate(
              angle: -0.2,
              origin: const Offset(-80, -80),
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.lightGreen.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Transform.rotate(
              angle: -0.2,
              origin: const Offset(80, 80),
              child: Container(
                width: 350,
                height: 350,
                decoration: BoxDecoration(
                  color: Colors.lightGreen.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
            ),
          ),
          
          // PageView for onboarding content
          PageView.builder(
            controller: _pageController,
            itemCount: onboardingPages.length,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemBuilder: (context, index) {
              return OnboardingPageContent(
                title: onboardingPages[index]['title'],
                subtitle: onboardingPages[index]['subtitle'],
                icon: onboardingPages[index]['icon'],
                motivationText: onboardingPages[index]['motivation'],
              );
            },
          ),
          
          // Dots indicator
          Positioned(
            bottom: 150,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingPages.length,
                (index) => _buildDot(index),
              ),
            ),
          ),
          
          // Buttons section
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _navigateToRegister,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black87,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      "Get Started",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                GestureDetector(
                  onTap: _navigateToLogin,
                  child: const Text(
                    "Log In",
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(int index) {
    return Container(
      height: 8,
      width: _currentPage == index ? 24 : 8,
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: _currentPage == index ? Colors.black87 : Colors.black26,
      ),
    );
  }
}

class OnboardingPageContent extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String motivationText;

  const OnboardingPageContent({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.motivationText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 100),
          Transform.rotate(
            angle: -0.1,
            alignment: Alignment.topLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          Align(
            alignment: Alignment.centerRight,
            child: Transform.rotate(
              angle: 0.1,
              child: Icon(icon, size: 80, color: Colors.black87),
            ),
          ),
          const SizedBox(height: 60),
          Align(
            alignment: Alignment.center,
            child: Text(
              motivationText,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black54,
                fontSize: 18,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }
}