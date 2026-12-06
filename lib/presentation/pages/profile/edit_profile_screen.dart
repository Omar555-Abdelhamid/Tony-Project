import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // Controllers for all fields (kept as you had)
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController(text: "example@mail.com");
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController bioController = TextEditingController();

  final TextEditingController universityController = TextEditingController();
  final TextEditingController facultyController = TextEditingController();

  // semester selection (1..8)
  int selectedSemester = 1;

  // language
  String selectedLanguage = "English";

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    bioController.dispose();
    universityController.dispose();
    facultyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Colors used in the design
    const mintGreen = Color(0xFFDFF0E3);
    const softGreen = Color(0xFFCCE3D0);
    const veryLightGray = Color(0xFFF5F6F7);
    

    return Scaffold(
      backgroundColor: veryLightGray,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: mintGreen,
        title: const Text(
          "Edit Profile",
          style: TextStyle(color: Color(0xFF111827), fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFF111827)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile picture area
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: softGreen,
                    child: const CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage("assets/profile.jpg"),
                      // if asset does not exist, it shows blank — you can replace with NetworkImage later
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () {
                      // TODO: implement image picker if you want later
                    },
                    child: const Text(
                      "Change Photo",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Personal Information Section
            sectionTitle("Personal Information"),
            buildInput("Full Name", nameController),
            buildInput("Email", emailController, readOnly: true),
            buildInput("Phone Number", phoneController),
            buildInput("Bio", bioController, maxLines: 3),

            const SizedBox(height: 20),

            // Academic Information Section
            sectionTitle("Academic Information"),
            buildInput("University", universityController),
            buildInput("Faculty", facultyController),

            const SizedBox(height: 12),
            const Text(
              "Semester",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF4B5563)),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButton<int>(
                value: selectedSemester,
                isExpanded: true,
                underline: Container(),
                items: List.generate(8, (index) {
                  final sem = index + 1;
                  return DropdownMenuItem(value: sem, child: Text('Semester $sem'));
                }),
                onChanged: (value) {
                  setState(() {
                    selectedSemester = value ?? 1;
                  });
                },
              ),
            ),

            const SizedBox(height: 20),

            // Preferences section
            sectionTitle("Preferences"),
            const Text(
              "Language",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF4B5563)),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButton<String>(
                value: selectedLanguage,
                isExpanded: true,
                underline: Container(),
                items: const [
                  DropdownMenuItem(value: "English", child: Text("English")),
                  DropdownMenuItem(value: "Arabic", child: Text("Arabic")),
                ],
                onChanged: (value) {
                  setState(() {
                    if (value != null) selectedLanguage = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 80), // spacing before bottom button
          ],
        ),
      ),

      // Save button as bottom bar
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              // Here normally you would send data to backend.
              // Instead of showing SnackBar, we show central dialog:
              _showSuccessDialog();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text(
              "Save Changes",
              style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }

  // Reusable section title widget
  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
      ),
    );
  }

  // Reusable input builder
  Widget buildInput(String label, TextEditingController controller, {bool readOnly = false, int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF4B5563))),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            readOnly: readOnly,
            maxLines: maxLines,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              hintText: label,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
          ),
        ],
      ),
    );
  }

  // The central success dialog (matches the image style)
  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, // force user to press button
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 20, offset: const Offset(0, 8))],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // green circular icon background + inner green circle with check
                Container(
                  width: 76,
                  height: 76,
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFDFF0E3)),
                  child: Center(
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF4CAF50)),
                      child: const Icon(Icons.check, color: Colors.white, size: 36),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                const Text(
                  'Success',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Profile updated successfully!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: Color(0xFF6B7280)),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // close dialog
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E1E1E),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Continue', style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
