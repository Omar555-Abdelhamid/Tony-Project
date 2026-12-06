import 'package:flutter/material.dart';
import 'chat_conversation_screen.dart';
import 'student_details_screen.dart';

class ReportDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> report; // ✅ أضف هذا

  const ReportDetailsScreen({super.key, required this.report}); // ✅ أضف required

  @override
  State<ReportDetailsScreen> createState() => _ReportDetailsScreenState();
}

class _ReportDetailsScreenState extends State<ReportDetailsScreen> {
  late String reportStatus;
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    reportStatus = widget.report['status'] ?? 'New'; // ✅ ابدأ بالحالة الفعلية
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A8A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Report Details',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Report Type & Status
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFEF4444), Color(0xFFF87171)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.warning_amber,
                          color: Colors.white,
                          size: 32,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Report Type',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                widget.report['type'], // ✅ استخدم بيانات الـ Report
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Reporter Information
            const Text(
              'Reporter Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E3A8A),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor:
                            const Color(0xFF1E3A8A).withOpacity(0.1),
                        child: Text(
                          widget.report['reporterName'].substring(0, 1), // ✅ استخدم بيانات الـ Report
                          style: const TextStyle(
                            color: Color(0xFF1E3A8A),
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.report['reporterName'], // ✅ استخدم بيانات الـ Report
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              widget.report['reporterEmail'] ?? '${widget.report['reporterName'].toLowerCase().replaceAll(' ', '.')}@student.edu',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          _openChatWithReporter();
                        },
                        icon: const Icon(Icons.message_outlined),
                        style: IconButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF1E3A8A).withOpacity(0.1),
                          foregroundColor: const Color(0xFF1E3A8A),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Reported User Information
            const Text(
              'Reported User',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E3A8A),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.red.withOpacity(0.3)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.red.withOpacity(0.1),
                        child: Text(
                          widget.report['reportedUser'].substring(0, 1), // ✅ استخدم بيانات الـ Report
                          style: const TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.report['reportedUser'], // ✅ استخدم بيانات الـ Report
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              widget.report['reportedEmail'] ?? '${widget.report['reportedUser'].toLowerCase().replaceAll(' ', '.')}@student.edu',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      PopupMenuButton(
                        icon: const Icon(Icons.more_vert),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        itemBuilder: (context) => [
                          const PopupMenuItem(
                            value: 'view',
                            child: Row(
                              children: [
                                Icon(Icons.visibility_outlined,
                                    color: Color(0xFF1E3A8A)),
                                SizedBox(width: 12),
                                Text('View Profile'),
                              ],
                            ),
                          ),
                          const PopupMenuItem(
                            value: 'contact',
                            child: Row(
                              children: [
                                Icon(Icons.message_outlined,
                                    color: Color(0xFF1E3A8A)),
                                SizedBox(width: 12),
                                Text('Contact'),
                              ],
                            ),
                          ),
                          const PopupMenuItem(
                            value: 'block',
                            child: Row(
                              children: [
                                Icon(Icons.block, color: Colors.red),
                                SizedBox(width: 12),
                                Text('Block User'),
                              ],
                            ),
                          ),
                        ],
                        onSelected: (value) {
                          if (value == 'block') {
                            _showBlockUserDialog();
                          } else if (value == 'view') {
                            _viewUserProfile();
                          } else if (value == 'contact') {
                            _contactReportedUser();
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Report Details
            const Text(
              'Report Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E3A8A),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.calendar_today,
                          size: 18, color: Colors.grey[600]),
                      const SizedBox(width: 8),
                      Text(
                        'Reported on ${widget.report['date']}', // ✅ استخدم بيانات الـ Report
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.report['description'], // ✅ استخدم بيانات الـ Report
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey[800],
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Status Management
            const Text(
              'Status Management',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E3A8A),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: reportStatus,
                    decoration: InputDecoration(
                      labelText: 'Change Status',
                      prefixIcon: const Icon(Icons.flag),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: ['New', 'In Progress', 'Resolved']
                        .map((status) => DropdownMenuItem(
                              value: status,
                              child: Text(status),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() => reportStatus = value!);
                    },
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _notesController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Admin Notes',
                      hintText: 'Add internal notes about this report...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _showDismissDialog();
                    },
                    icon: const Icon(Icons.cancel_outlined),
                    label: const Text('Dismiss'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.orange,
                      side: const BorderSide(color: Colors.orange),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      _saveChanges();
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Save'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E3A8A),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }




void _viewUserProfile() {
  // ✅ افتح بروفايل الـ Reported User باستخدام StudentDetailsScreen
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => StudentDetailsScreen(
        student: {
          'id': 'reported_${widget.report['id']}',
          'name': widget.report['reportedUser'],
          'email': widget.report['reportedEmail'] ?? '${widget.report['reportedUser'].toLowerCase().replaceAll(' ', '.')}@student.edu',
          'phone': '+20 XXX XXX XXXX', // يمكنك إضافة بيانات افتراضية أو من الـ report
          'semester': 3, // بيانات افتراضية
          'registeredDate': '2024-01-01', // بيانات افتراضية
          'hasIdCard': true, // بيانات افتراضية
          'courses': [
            'Course 1',
            'Course 2',
            'Course 3',
          ], // بيانات افتراضية
        },
      ),
    ),
  );
}





  void _saveChanges() {
    // Implement save functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Changes saved successfully!'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }

  void _openChatWithReporter() {
  // ✅ افتح شات مع الـ Reporter باستخدام الـ ChatConversationScreen الموجودة
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => ChatConversationScreen(
        student: {
          'studentId': widget.report['id'],
          'studentName': widget.report['reporterName'],
          'isOnline': true, // أو أي بيانات أخرى تحتاجها
          'lastMessage': 'Started chat about report',
          'time': 'Now',
        },
      ),
    ),
  );
}

void _contactReportedUser() {
  // ✅ افتح شات مع الـ Reported User باستخدام الـ ChatConversationScreen الموجودة
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => ChatConversationScreen(
        student: {
          'studentId': 'reported_${widget.report['id']}',
          'studentName': widget.report['reportedUser'],
          'isOnline': false, // أو أي بيانات أخرى تحتاجها
          'lastMessage': 'Contact regarding report',
          'time': 'Now',
        },
      ),
    ),
  );
}



// void _viewUserProfile() {
//   // ✅ افتح بروفايل الـ Reported User
//   // لو معندكش صفحة بروفايل منفصلة، ممكن تفتح الـ ChatConversationScreen
//   Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => ChatConversationScreen(
//         student: {
//           'studentId': 'reported_${widget.report['id']}',
//           'studentName': widget.report['reportedUser'],
//           'isOnline': false,
//           'lastMessage': 'Viewing profile',
//           'time': 'Now',
//         },
//       ),
//     ),
//   );
// }



  void _showDismissDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Dismiss Report'),
        content: const Text('Are you sure you want to dismiss this report?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() => reportStatus = 'Resolved');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Report dismissed'),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            child: const Text('Dismiss'),
          ),
        ],
      ),
    );
  }

  void _showBlockUserDialog() {
    final reasonController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Block User'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Please provide a reason for blocking this user:'),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Enter reason...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('User blocked successfully'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Block'),
          ),
        ],
      ),
    );
  }

  // void _openChatWithReporter() {
  //   // Implement chat functionality
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       content: Text('Opening chat with ${widget.report['reporterName']}'),
  //       backgroundColor: const Color(0xFF1E3A8A),
  //     ),
  //   );
  // }

  // void _viewUserProfile() {
  //   // Implement view profile functionality
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       content: Text('Viewing ${widget.report['reportedUser']}\'s profile'),
  //       backgroundColor: const Color(0xFF1E3A8A),
  //     ),
  //   );
  // }

  // void _contactReportedUser() {
  //   // Implement contact functionality
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       content: Text('Contacting ${widget.report['reportedUser']}'),
  //       backgroundColor: const Color(0xFF1E3A8A),
  //     ),
  //   );
  // }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }
}