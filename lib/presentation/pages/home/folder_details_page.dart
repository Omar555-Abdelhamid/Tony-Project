// lib/folder_details_page.dart
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../upload/upload_material_page.dart'; // <--- تأكدي من المسار الصحيح لمشروعك

// --- 🎨 Color Palette ---
final Color kPageBgColor = const Color(0xFFF8F9FA);
final Color kHeaderBgColor = const Color(0xFFFFFFFF);
final Color kPrimaryTextColor = const Color(0xFF1E1E1E);
final Color kSecondaryTextColor = const Color(0xFF5F5F5F);
final Color kCardBgColor = const Color(0xFFFFFFFF);

class FolderDetailsPage extends StatefulWidget {
  final String folderName;
  final String
  folderPath; // المسار الكامل للفولدر (مثال: "Courses > Math > Lecture Notes")

  const FolderDetailsPage({
    super.key,
    required this.folderName,
    required this.folderPath,
  });

  @override
  State<FolderDetailsPage> createState() => _FolderDetailsPageState();
}

class _FolderDetailsPageState extends State<FolderDetailsPage> {
  // بيانات وهمية للملفات داخل الفولدر
  // <--- يمكن تحديث هذه القائمة في حالة إضافة/حذف/تعديل ملف
  final List<Map<String, dynamic>> _files = [
    {'name': 'Lecture 1 - Intro.pdf', 'type': 'PDF', 'size': '2.5 MB'},
    {'name': 'Lecture 1 - Slides.pptx', 'type': 'PPTX', 'size': '15 MB'},
    {'name': 'Homework 1.docx', 'type': 'DOCX', 'size': '0.8 MB'},
    {'name': 'Study Guide.pdf', 'type': 'PDF', 'size': '1.2 MB'},
    {'name': 'Video - Topic 1.mp4', 'type': 'MP4', 'size': '50 MB'},
  ];

  @override
  Widget build(BuildContext context) {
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
          widget.folderName, // <--- استخدام widget.folderName
          style: TextStyle(
            color: kPrimaryTextColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          // <--- زر الإضافة (Add/Upload) الذي في الصورة
          IconButton(
            icon: Icon(Icons.add_circle_outline, color: kPrimaryTextColor),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UploadMaterialPage(
                    initialPath:
                        widget.folderPath, // <--- تمرير المسار لصفحة رفع المواد
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _files.length,
        itemBuilder: (context, index) {
          final file = _files[index];
          return _buildFileCard(context, file, index); // <--- تمرير الـ index
        },
      ),
    );
  }

  // <--- دالة لبناء كارد الملف
  Widget _buildFileCard(
    BuildContext context,
    Map<String, dynamic> file,
    int index,
  ) {
    IconData fileIcon;
    Color iconColor;
    switch (file['type']) {
      case 'PDF':
        fileIcon = Icons.picture_as_pdf;
        iconColor = Colors.red.shade700;
        break;
      case 'PPTX':
        fileIcon = Icons.slideshow;
        iconColor = Colors.orange.shade700;
        break;
      case 'DOCX':
        fileIcon = Icons.description;
        iconColor = Colors.blue.shade700;
        break;
      case 'MP4':
        fileIcon = Icons.videocam;
        iconColor = Colors.purple.shade700;
        break;
      default:
        fileIcon = Icons.insert_drive_file;
        iconColor = kSecondaryTextColor;
    }

    return Container(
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
          // أيقونة الملف مع خلفية دائرية خفيفة
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(fileIcon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  file['name'],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: kPrimaryTextColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  "${file['type']} • ${file['size']}",
                  style: TextStyle(fontSize: 12, color: kSecondaryTextColor),
                ),
              ],
            ),
          ),
          // زر التنزيل
          IconButton(
            icon: Icon(Icons.download_outlined, color: kPrimaryTextColor),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Downloading ${file['name']}...")),
              );
              // TODO: أضف منطق تنزيل الملف هنا
            },
          ),
          // <--- زر النقاط الثلاث (More Options)
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert, color: kSecondaryTextColor),
            onSelected: (String result) {
              _handleFileOptions(
                context,
                file,
                index,
                result,
              ); // <--- تمرير الـ file والـ index
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'share',
                child: ListTile(
                  leading: Icon(Icons.share),
                  title: Text('Share'),
                ),
              ),
              const PopupMenuItem<String>(
                value: 'rename',
                child: ListTile(
                  leading: Icon(Icons.edit),
                  title: Text('Rename'),
                ),
              ),
              const PopupMenuItem<String>(
                value: 'move',
                child: ListTile(
                  leading: Icon(Icons.drive_file_move_outline),
                  title: Text('Move'),
                ),
              ),
              const PopupMenuItem<String>(
                value: 'delete',
                child: ListTile(
                  leading: Icon(Icons.delete_outline, color: Colors.red),
                  title: Text('Delete', style: TextStyle(color: Colors.red)),
                ),
              ),
              const PopupMenuItem<String>(
                value: 'details',
                child: ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('Details'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // <--- دالة للتعامل مع خيارات الملف
  void _handleFileOptions(
    BuildContext context,
    Map<String, dynamic> file,
    int index,
    String option,
  ) async {
    String message = "${file['name']} - $option tapped!";
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
    print(message);

    switch (option) {
      case 'share':
        await Share.share("Check out this file: ${file['name']}");
        break;
      case 'rename':
        _showRenameDialog(context, file, index);
        break;
      case 'move':
        // TODO: أضف منطق عرض BottomSheet لاختيار مجلد جديد
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Move functionality not yet implemented"),
          ),
        );
        break;
      case 'delete':
        _showDeleteConfirmationDialog(context, file, index);
        break;
      case 'details':
        _showDetailsDialog(context, file);
        break;
    }
  }

  // دالة مساعدة لعرض نافذة إعادة التسمية
  void _showRenameDialog(
    BuildContext context,
    Map<String, dynamic> file,
    int index,
  ) {
    TextEditingController renameController = TextEditingController(
      text: file['name'],
    );
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Rename File"),
          content: TextField(
            controller: renameController,
            decoration: const InputDecoration(hintText: "Enter new file name"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                if (renameController.text.isNotEmpty) {
                  setState(() {
                    _files[index]['name'] = renameController.text;
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("File renamed to ${renameController.text}"),
                    ),
                  );
                }
              },
              child: const Text("Rename"),
            ),
          ],
        );
      },
    );
  }

  // دالة مساعدة لعرض نافذة تأكيد الحذف
  void _showDeleteConfirmationDialog(
    BuildContext context,
    Map<String, dynamic> file,
    int index,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Delete File"),
          content: Text("Are you sure you want to delete ${file['name']}?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _files.removeAt(index);
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("${file['name']} deleted!")),
                );
              },
              child: const Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  // دالة مساعدة لعرض تفاصيل الملف
  void _showDetailsDialog(BuildContext context, Map<String, dynamic> file) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("File Details"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Name: ${file['name']}"),
              Text("Type: ${file['type']}"),
              Text("Size: ${file['size']}"),
              // يمكنك إضافة المزيد من التفاصيل هنا
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"),
            ),
          ],
        );
      },
    );
  }
}
