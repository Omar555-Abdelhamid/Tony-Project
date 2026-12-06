// lib/courses_page.dart - هذا هو الكود الذي قدمتيه بنفسك للدمج
import 'package:flutter/material.dart';
import 'folders_page.dart'; // سنستورد صفحة الفولدرات
import '../../../data/models/models.dart'; 

class CoursesPage extends StatefulWidget {
  const CoursesPage({super.key});

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  // --- 🎨 Color Palette (يمكن توحيدها مع الصفحات الأخرى) ---
  final Color kPageBgColor = const Color(0xFFF8F9FA);
  final Color kHeaderBgColor = const Color(0xFFFFFFFF);
  final Color kPrimaryTextColor = const Color(0xFF1E1E1E);
  final Color kSecondaryTextColor = const Color(0xFF5F5F5F);
  final Color kCardBgColor = const Color(0xFFFFFFFF);
  final Color kAccentColor = const Color(0xFF5ABCB9);

  // State متغير لتحديد ما إذا كنا نعرض الفصول الدراسية أم كورسات فصل دراسي محدد
  int?
  _selectedSemester; // null يعني نعرض الفصول الدراسية، قيمة يعني نعرض كورسات هذا الفصل

  @override
  Widget build(BuildContext context) {
    // تحديد العنوان بناءً على الحالة
    String pageTitle = _selectedSemester == null
        ? "Semesters"
        : "Semester $_selectedSemester Courses";

    // تحديد محتوى الـ body بناءً على الحالة
    Widget bodyContent = _selectedSemester == null
        ? _buildSemesterList() // عرض قائمة الفصول الدراسية
        : _buildCourseList(_selectedSemester!); // عرض قائمة الكورسات لفصل محدد

    return Scaffold(
      backgroundColor: kPageBgColor,
      appBar: AppBar(
        backgroundColor: kHeaderBgColor,
        elevation: 0,
        leading:
            _selectedSemester !=
                null // زر الرجوع يظهر فقط عند عرض الكورسات
            ? IconButton(
                icon: Icon(Icons.arrow_back, color: kPrimaryTextColor),
                onPressed: () {
                  setState(() {
                    _selectedSemester = null; // العودة لعرض الفصول الدراسية
                  });
                },
              )
            : null, // لا يوجد زر رجوع إذا كنا في عرض الفصول الدراسية (لأننا في Bottom Nav)
        title: Text(
          pageTitle,
          style: TextStyle(
            color: kPrimaryTextColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_outlined, color: kPrimaryTextColor),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Notifications Tapped")),
              );
            },
          ),
        ],
      ),
      body: bodyContent,
    );
  }

  // <--- دالة لبناء قائمة الفصول الدراسية --->
  Widget _buildSemesterList() {
    final List<int> semesters = mockSemestersData.keys.toList()..sort();
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: semesters.length,
      itemBuilder: (context, index) {
        final semesterNumber = semesters[index];
        return _buildSemesterCard(context, semesterNumber);
      },
    );
  }

  Widget _buildSemesterCard(BuildContext context, int semesterNumber) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedSemester =
              semesterNumber; // تحديث الحالة لعرض كورسات هذا الفصل
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: kCardBgColor,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_today_outlined, color: kAccentColor, size: 30),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                "Semester $semesterNumber",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: kPrimaryTextColor,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: kSecondaryTextColor, size: 18),
          ],
        ),
      ),
    );
  }

  // <--- دالة لبناء قائمة الكورسات لفصل دراسي محدد --->
  Widget _buildCourseList(int semesterNumber) {
    final List<Course> courses = mockSemestersData[semesterNumber]!;
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];
        return _buildCourseCard(context, course);
      },
    );
  }

  Widget _buildCourseCard(BuildContext context, Course course) {
    return GestureDetector(
      onTap: () {
        // عند النقر على كارت الكورس، ننتقل إلى FoldersPage الخاصة بهذا الكورس
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FoldersPage(courseTitle: course.name),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: kCardBgColor,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.book_outlined, color: kAccentColor, size: 30),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                course.name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: kPrimaryTextColor,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: kSecondaryTextColor, size: 18),
          ],
        ),
      ),
    );
  }
}
