// lib/upload_material_page.dart
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart'; // لاختيار أي نوع من الملفات
import 'dart:io'; // لاستخدام File

class UploadMaterialPage extends StatefulWidget {
  final String initialPath; // هذا المسار إجباري لصفحة رفع المواد

  const UploadMaterialPage({super.key, required this.initialPath});

  @override
  State<UploadMaterialPage> createState() => _UploadMaterialPageState();
}

class _UploadMaterialPageState extends State<UploadMaterialPage> {
  // --- 🎨 Color Palette ---
  final Color kPrimaryColor = const Color(0xFF1E1E1E);
  final Color kSecondaryColor = const Color(0xFF5F5F5F);
  final Color kAccentColor = const Color(0xFFD6EADF);
  final Color kCardBgColor = const Color(0xFFFFFFFF);
  final Color kBackgroundColor = const Color(0xFFF8F9FA);

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _pathController =
      TextEditingController(); // للتحكم في حقل المسار

  final List<File> _uploadedFiles = []; // للملفات المراد رفعها

  @override
  void initState() {
    super.initState();
    _pathController.text =
        widget.initialPath; // تعيين المسار الأولي من الـ constructor
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _pathController.dispose();
    super.dispose();
  }

  // لاختيار ملفات لـ "Upload Material"
  Future<void> _pickFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType
          .any, // يمكن تحديد أنواع معينة مثل FileType.pdf, FileType.image, etc.
      allowedExtensions: [
        'pdf',
        'docx',
        'pptx',
        'jpg',
        'jpeg',
        'png',
        'mp4',
      ], // أمثلة لأنواع الملفات المسموح بها
    );

    if (result != null) {
      setState(() {
        // إضافة الملفات الجديدة إلى القائمة الموجودة
        _uploadedFiles.addAll(result.paths.map((path) => File(path!)).toList());
      });
    }
  }

  void _removeFile(int index) {
    setState(() {
      _uploadedFiles.removeAt(index);
    });
  }

  void _uploadMaterial() {
    if (_titleController.text.isEmpty) {
      _showSnackBar("Please enter a title for the material.");
      return;
    }
    if (_uploadedFiles.isEmpty) {
      _showSnackBar("Please upload at least one file.");
      return;
    }
    if (_pathController.text.isEmpty) {
      _showSnackBar("Destination folder path is missing.");
      return;
    }

    // هنا يتم جمع البيانات وإرسالها إلى الخادم أو التعامل معها
    print("Uploading Material:");
    print("Title: ${_titleController.text}");
    print("Description: ${_descriptionController.text}");
    print("Path: ${_pathController.text}");
    print(
      "Files: ${_uploadedFiles.map((f) => f.path.split('/').last).toList()}",
    );

    _showSnackBar("Material Uploaded Successfully!");

    // بعد الرفع الناجح، يمكنك العودة إلى الشاشة السابقة أو مسح الحقول
    Navigator.pop(context);
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kCardBgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: kPrimaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Upload Material",
          style: TextStyle(
            color: kPrimaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("Material Details"),
            const SizedBox(height: 15),

            _buildTextField("Title", _titleController, "Enter material title"),
            const SizedBox(height: 15),
            _buildTextField(
              "Description (Optional)",
              _descriptionController,
              "Add a brief description",
            ),
            const SizedBox(height: 20),

            _buildSectionTitle("Destination Folder"),
            _buildPathDisplayField(), // حقل عرض المسار الثابت
            const SizedBox(height: 20),

            _buildSectionTitle("Upload Files"),
            _buildFileUploader(),
            const SizedBox(height: 30),

            // Upload Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _uploadMaterial,
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Upload Material",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- UI Components ---

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: kPrimaryColor,
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    String hint,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: kSecondaryColor)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: kCardBgColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: hint,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 15,
                horizontal: 12,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPathDisplayField() {
    return Container(
      decoration: BoxDecoration(
        color: kCardBgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: TextField(
        controller: _pathController,
        readOnly: true, // لمنع التحرير المباشر
        style: TextStyle(color: kPrimaryColor, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          hintText: "Destination folder path",
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 15,
            horizontal: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildFileUploader() {
    return Column(
      children: [
        GestureDetector(
          onTap: _pickFiles,
          child: Container(
            height: 150,
            decoration: BoxDecoration(
              color: kCardBgColor,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.grey.shade300, width: 2),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.cloud_upload_outlined,
                    size: 50,
                    color: kSecondaryColor,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Drop files here or Browse",
                    style: TextStyle(color: kSecondaryColor),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Supports PDF, DOCX, PPTX, Images, Videos", // يمكن تحديث هذه بناءً على allowedExtensions
                    style: TextStyle(
                      fontSize: 10,
                      color: kSecondaryColor.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (_uploadedFiles.isNotEmpty) ...[
          const SizedBox(height: 20),
          // List of uploaded files
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _uploadedFiles.length,
            itemBuilder: (context, index) {
              final file = _uploadedFiles[index];
              return Card(
                color: kCardBgColor,
                margin: const EdgeInsets.only(bottom: 10),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      Icon(Icons.insert_drive_file, color: kPrimaryColor),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          file.path.split('/').last, // اسم الملف فقط
                          style: TextStyle(
                            color: kPrimaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () => _removeFile(index),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ],
    );
  }
}
