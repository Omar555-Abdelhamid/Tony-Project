// lib/upload_page.dart

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // لاختيار الصور/الملفات
import 'package:file_picker/file_picker.dart'; // لاختيار أي نوع من الملفات
import 'dart:io'; // لاستخدام File

class UploadPage extends StatefulWidget {
  // <--- إضافة: لاستقبال المسار الأولي
  final String? initialPath;
  const UploadPage({super.key, this.initialPath});

  @override
  State<UploadPage> createState() => _UploadPageState();
}

enum ContentType { post, material }

class _UploadPageState extends State<UploadPage> {
  // --- 🎨 Color Palette ---
  final Color kPrimaryColor = const Color(0xFF1E1E1E);
  final Color kSecondaryColor = const Color(0xFF5F5F5F);
  final Color kAccentColor = const Color(0xFFD6EADF);
  final Color kCardBgColor = const Color(0xFFFFFFFF);
  final Color kBackgroundColor = const Color(0xFFF8F9FA);

  ContentType _selectedContentType = ContentType.post;
  final TextEditingController _postTextController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _folderSearchController = TextEditingController();

  File? _selectedImage; // للصورة في حالة "Create Post"
  final List<File> _uploadedFiles = []; // للملفات في حالة "Upload Material"
  String? _selectedFolder; // اسم الفولدر المختار

  // Mock Folders (ستأتي من Backend لاحقاً)
  final List<String> _mockFolders = [
    "My Documents",
    "Physics Lectures",
    "Calculus Homework",
    "AI Project Files",
    "General Notes",
    "Old Exams",
    "Assignments",
  ];
  List<String> _filteredFolders = [];

  @override
  void initState() {
    super.initState();
    _filteredFolders = _mockFolders; // تهيئة قائمة الفولدرات
    _folderSearchController.addListener(_filterFolders);

    // <--- إضافة: معالجة initialPath هنا
    if (widget.initialPath != null) {
      _selectedContentType =
          ContentType.material; // إذا تم تمرير مسار، فاجعلي النوع "Material"
      // تعيين المسار المبدئي كفولدر مختار فقط إذا كان موجوداً في القائمة
      if (_mockFolders.contains(widget.initialPath)) {
        _selectedFolder = widget.initialPath;
      }
    }
  }

  @override
  void dispose() {
    _postTextController.dispose();
    _descriptionController.dispose();
    _folderSearchController.dispose();
    super.dispose();
  }

  void _filterFolders() {
    String query = _folderSearchController.text.toLowerCase();
    setState(() {
      _filteredFolders = _mockFolders
          .where((folder) => folder.toLowerCase().contains(query))
          .toList();
    });
  }

  // لاختيار صورة للبوست
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  // لاختيار ملفات لـ "Upload Material"
  Future<void> _pickFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.any, // يمكن تحديد أنواع معينة مثل FileType.pdf
    );

    if (result != null) {
      setState(() {
        _uploadedFiles.addAll(result.paths.map((path) => File(path!)).toList());
      });
    }
  }

  void _removeFile(int index) {
    setState(() {
      _uploadedFiles.removeAt(index);
    });
  }

  void _publishContent() {
    // منطق النشر هنا
    String message = "Content Published!";
    if (_selectedContentType == ContentType.post) {
      if (_postTextController.text.isEmpty && _selectedImage == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please add text or an image for your post!"),
          ),
        );
        return;
      }
      message = "Post: ${_postTextController.text}";
      if (_selectedImage != null) message += " with image.";
    } else {
      if (_selectedFolder == null || _uploadedFiles.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Please select a folder and upload at least one file!",
            ),
          ),
        );
        return;
      }
      message =
          "Material Uploaded to $_selectedFolder: ${_uploadedFiles.length} files.";
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
    Navigator.pop(context); // العودة للصفحة السابقة بعد النشر
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: kPrimaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Upload Content',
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
            // 2) Content Type Selector
            _buildContentTypeSelector(),
            const SizedBox(height: 25),

            if (_selectedContentType == ContentType.post) ...[
              // Create Post UI
              _buildPostTextField(),
              const SizedBox(height: 15),
              _buildImagePicker(),
            ] else ...[
              // Upload Material UI
              _buildSectionTitle("Select Folder"),
              _buildFolderSelector(),
              const SizedBox(height: 20),
              _buildSectionTitle("Upload Files"),
              _buildFileUploader(),
            ],
            const SizedBox(height: 25),

            // 5) Description Text Area (مشتركة للبوست والملف)
            _buildSectionTitle("Description (Optional)"),
            _buildDescriptionTextField(),
            const SizedBox(height: 30),

            // 7) Publish Button
            _buildPublishButton(),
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
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: kPrimaryColor,
        ),
      ),
    );
  }

  Widget _buildContentTypeSelector() {
    return Container(
      padding: const EdgeInsets.all(8),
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
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: _buildContentTypeTab(
              label: "Create Post",
              type: ContentType.post,
              icon: Icons.edit_outlined,
            ),
          ),
          Expanded(
            child: _buildContentTypeTab(
              label: "Upload Material",
              type: ContentType.material,
              icon: Icons.folder_open_outlined,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentTypeTab({
    required String label,
    required ContentType type,
    required IconData icon,
  }) {
    bool isSelected = _selectedContentType == type;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedContentType = type;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? Colors.white : kPrimaryColor),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : kPrimaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostTextField() {
    return TextField(
      controller: _postTextController,
      maxLines: 8,
      decoration: InputDecoration(
        hintText: "What's on your mind? Share text or ask a question...",
        filled: true,
        fillColor: kCardBgColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: kPrimaryColor, width: 2),
        ),
      ),
    );
  }

  Widget _buildImagePicker() {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          color: kCardBgColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.grey.shade300, width: 2),
          image: _selectedImage != null
              ? DecorationImage(
                  image: FileImage(_selectedImage!),
                  fit: BoxFit.cover,
                )
              : null,
        ),
        child: _selectedImage == null
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.image_outlined,
                      size: 50,
                      color: kSecondaryColor,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Add Image (Optional)",
                      style: TextStyle(color: kSecondaryColor),
                    ),
                  ],
                ),
              )
            : null,
      ),
    );
  }

  Widget _buildFolderSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: kCardBgColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          hint: Text(
            _selectedFolder ?? "Select a folder",
            style: TextStyle(color: kSecondaryColor),
          ),
          value: _selectedFolder,
          icon: Icon(Icons.arrow_drop_down, color: kPrimaryColor),
          onChanged: (String? newValue) {
            setState(() {
              _selectedFolder = newValue;
            });
          },
          items: _mockFolders.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(value: value, child: Text(value));
          }).toList(),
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

  Widget _buildDescriptionTextField() {
    return TextField(
      controller: _descriptionController,
      maxLines: 5,
      decoration: InputDecoration(
        hintText: "Add a description or caption...",
        filled: true,
        fillColor: kCardBgColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: kPrimaryColor, width: 2),
        ),
      ),
    );
  }

  Widget _buildPublishButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _publishContent,
        style: ElevatedButton.styleFrom(
          backgroundColor: kPrimaryColor,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: const Text(
          "Publish",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
