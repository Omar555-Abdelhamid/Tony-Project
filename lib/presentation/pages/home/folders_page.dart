// lib/folders_page.dart
import 'package:flutter/material.dart';
import 'folder_details_page.dart'; // ستحتاجين لصفحة تفاصيل الفولدر

class FoldersPage extends StatelessWidget {
  final String courseTitle; // اسم الكورس الذي أتت منه هذه الصفحة

  const FoldersPage({super.key, required this.courseTitle});

  // --- 🎨 Color Palette ---
  final Color kPageBgColor = const Color(0xFFF8F9FA);
  final Color kHeaderBgColor = const Color(0xFFFFFFFF);
  final Color kPrimaryTextColor = const Color(0xFF1E1E1E);
  final Color kSecondaryTextColor = const Color(0xFF5F5F5F);
  final Color kCardBgColor = const Color(0xFFFFFFFF);
  final Color kAccentColor = const Color(0xFF5ABCB9);

  @override
  Widget build(BuildContext context) {
    // بيانات وهمية للفولدرات لهذا الكورس
    final List<String> mockFolders = [
      'Lecture Notes',
      'Assignments',
      'Labs',
      'Exams',
      'Resources',
      'Past Papers',
      'Solutions',
      'Discussions',
    ];

    return Scaffold(
      backgroundColor: kPageBgColor,
      appBar: AppBar(
        backgroundColor: kHeaderBgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: kPrimaryTextColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "$courseTitle Folders",
          style: TextStyle(
            color: kPrimaryTextColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: kPrimaryTextColor),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Search Folders Tapped")),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: mockFolders.length,
        itemBuilder: (context, index) {
          final folderName = mockFolders[index];
          return _buildFolderCard(context, folderName);
        },
      ),
    );
  }

  Widget _buildFolderCard(BuildContext context, String folderName) {
    return GestureDetector(
      onTap: () {
        // عند النقر على الفولدر، ننتقل إلى صفحة تفاصيل الفولدر
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FolderDetailsPage(
              folderName: folderName,
              folderPath: folderName,
            ),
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
            Icon(Icons.folder_outlined, color: kAccentColor, size: 30),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                folderName,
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
