import 'package:flutter/material.dart';
import 'package:mat_app/presentation/pages/auth/login_page.dart';
import 'package:mat_app/core/widgets/widgets.dart';
import 'package:mat_app/data/models/course_model.dart';


class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  int selectedSemester = 2;
  bool isRegularStudent = true;
  List<String> selectedCourses = [];

  // Mock Data - 6 مواد لكل semester
  final Map<int, List<Course>> semesterCourses = {
    1: [
      Course(id: '1', name: 'Introduction to Programming', semester: 1),
      Course(id: '2', name: 'Calculus I', semester: 1),
      Course(id: '3', name: 'Physics I', semester: 1),
      Course(id: '4', name: 'Digital Logic Design', semester: 1),
      Course(id: '5', name: 'Technical Writing', semester: 1),
      Course(id: '6', name: 'English Language I', semester: 1),
    ],
    2: [
      Course(id: '7', name: 'Data Structures & Algorithms', semester: 2),
      Course(id: '8', name: 'Web Development', semester: 2),
      Course(id: '9', name: 'Database Systems', semester: 2),
      Course(id: '10', name: 'Computer Networks', semester: 2),
      Course(id: '11', name: 'Operating Systems', semester: 2),
      Course(id: '12', name: 'Software Engineering', semester: 2),
    ],
    3: [
      Course(id: '13', name: 'Object-Oriented Programming', semester: 3),
      Course(id: '14', name: 'Computer Architecture', semester: 3),
      Course(id: '15', name: 'Discrete Mathematics', semester: 3),
      Course(id: '16', name: 'Linear Algebra', semester: 3),
      Course(id: '17', name: 'Probability & Statistics', semester: 3),
      Course(id: '18', name: 'Digital Electronics', semester: 3),
    ],
    4: [
      Course(id: '19', name: 'Artificial Intelligence', semester: 4),
      Course(id: '20', name: 'Machine Learning', semester: 4),
      Course(id: '21', name: 'Computer Graphics', semester: 4),
      Course(id: '22', name: 'Mobile Development', semester: 4),
      Course(id: '23', name: 'Information Security', semester: 4),
      Course(id: '24', name: 'Cloud Computing', semester: 4),
    ],
    5: [
      Course(id: '25', name: 'Advanced Algorithms', semester: 5),
      Course(id: '26', name: 'Compiler Design', semester: 5),
      Course(id: '27', name: 'Distributed Systems', semester: 5),
      Course(id: '28', name: 'Human-Computer Interaction', semester: 5),
      Course(id: '29', name: 'Image Processing', semester: 5),
      Course(id: '30', name: 'Network Security', semester: 5),
    ],
    6: [
      Course(id: '31', name: 'Big Data Analytics', semester: 6),
      Course(id: '32', name: 'Internet of Things', semester: 6),
      Course(id: '33', name: 'Blockchain Technology', semester: 6),
      Course(id: '34', name: 'Natural Language Processing', semester: 6),
      Course(id: '35', name: 'Computer Vision', semester: 6),
      Course(id: '36', name: 'DevOps', semester: 6),
    ],
    7: [
      Course(id: '37', name: 'Software Testing', semester: 7),
      Course(id: '38', name: 'Project Management', semester: 7),
      Course(id: '39', name: 'Parallel Computing', semester: 7),
      Course(id: '40', name: 'Quantum Computing', semester: 7),
      Course(id: '41', name: 'Game Development', semester: 7),
      Course(id: '42', name: 'Augmented Reality', semester: 7),
    ],
    8: [
      Course(id: '43', name: 'Graduation Project I', semester: 8),
      Course(id: '44', name: 'Advanced Topics in AI', semester: 8),
      Course(id: '45', name: 'Entrepreneurship', semester: 8),
      Course(id: '46', name: 'Research Methodology', semester: 8),
      Course(id: '47', name: 'Ethics in Computing', semester: 8),
      Course(id: '48', name: 'Internship', semester: 8),
    ],
  };

  @override
  void initState() {
    super.initState();
    _updateSelectedCourses();
  }

  void _updateSelectedCourses() {
    if (isRegularStudent) {
      // طالب منتظم: اختيار 6 مواد تلقائياً
      selectedCourses = semesterCourses[selectedSemester]!
          .map((course) => course.id)
          .toList();
    } else {
      // طالب غير منتظم: إعادة تعيين الاختيارات
      selectedCourses.clear();
    }
  }

  List<Course> _getAvailableCourses() {
    if (isRegularStudent) {
      return semesterCourses[selectedSemester]!;
    } else {
      // إرجاع كل المواد من semester 1 إلى 8
      List<Course> allCourses = [];
      for (int i = 1; i <= 8; i++) {
        allCourses.addAll(semesterCourses[i]!);
      }
      return allCourses;
    }
  }

  void _toggleCourse(String courseId) {
    if (isRegularStudent) return; // لا يمكن تغيير المواد للطالب المنتظم

    setState(() {
      if (selectedCourses.contains(courseId)) {
        selectedCourses.remove(courseId);
      } else {
        if (selectedCourses.length < 8) {
          selectedCourses.add(courseId);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('You can select maximum 8 courses'),
              duration: Duration(seconds: 2),
            ),
          );
        }
      }
    });
  }

  void _onContinue() {
    if (!isRegularStudent && selectedCourses.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one course'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // هنا سترسل البيانات للـ Backend
    print('Selected Semester: $selectedSemester');
    print('Is Regular Student: $isRegularStudent');
    print('Selected Courses: $selectedCourses');

    // عرض نافذة Success
    _showSuccessDialog();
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
              text: 'Continue to Login',
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        elevation: 0,
        toolbarHeight: 50,
        
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header Icon
                    Center(
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          // لون التعبئة الداخلي (الخلفية الدائرية)
                          // هذا هو اللون الأخضر الفاتح جداً والشفاف في الصورة
                          color: const Color.fromARGB(
                            50,
                            155,
                            232,
                            160,
                          ), // الأخضر الفاتح مع شفافية عالية (50)
                          shape: BoxShape.circle,
                          // **تم حذف الـ border**
                        ),
                        child: Icon(
                          // أيقونة شخص مجوفة (محيط)
                          Icons.person_outline,
                          // لون الأيقونة: أخضر أغمق قليلاً من لون الخلفية
                          color: const Color.fromARGB(255, 155, 232, 160),
                          size: 50,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Header
                    const Center(
                      child: Text(
                        'Complete Your Profile',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Center(
                      child: Text(
                        'Tell us about your semester',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Semester Dropdown
                    const Text(
                      'Select Semester',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 2),
                        borderRadius: BorderRadius.circular(
                          12,
                        ), // حواف دائرية بدلاً من 30
                      ),
                      child: DropdownButton<int>(
                        value: selectedSemester,
                        isExpanded: true,
                        underline: const SizedBox(),
                        icon: const Icon(Icons.keyboard_arrow_down),
                        items: List.generate(
                          8,
                          (index) => DropdownMenuItem(
                            value: index + 1,
                            child: Text(
                              'Semester ${index + 1}',
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                        onChanged: (value) {
                          setState(() {
                            selectedSemester = value!;
                            _updateSelectedCourses();
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Regular Student Checkbox
                    InkWell(
                      onTap: () {
                        setState(() {
                          isRegularStudent = !isRegularStudent;
                          _updateSelectedCourses();
                        });
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: isRegularStudent
                                  ? Colors.black
                                  : Colors.white,
                              border: Border.all(color: Colors.black, width: 2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: isRegularStudent
                                ? const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 20,
                                  )
                                : null,
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'I am a Regular Student',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Available Courses Header
                    Row(
                      children: [
                        const Icon(Icons.menu_book, size: 24),
                        const SizedBox(width: 8),
                        const Text(
                          'Available Courses',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (!isRegularStudent) ...[
                          const Spacer(),
                          Text(
                            '${selectedCourses.length}/8',
                            style: TextStyle(
                              fontSize: 14,
                              color: selectedCourses.length == 8
                                  ? Colors.red
                                  : Colors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Courses List
                    ..._getAvailableCourses().map((course) {
                      final isSelected = selectedCourses.contains(course.id);
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          title: Text(
                            course.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          trailing: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.black : Colors.white,
                              border: Border.all(color: Colors.black, width: 2),
                              shape: BoxShape.circle,
                            ),
                            child: isSelected
                                ? const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 18,
                                  )
                                : null,
                          ),
                          onTap: () => _toggleCourse(course.id),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),

            // Continue Button
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _onContinue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        12,
                      ), // حواف دائرية بدلاً من 30
                    ),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
