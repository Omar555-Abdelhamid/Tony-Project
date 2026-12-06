import 'package:flutter/material.dart';
import 'package:mat_app/presentation/pages/Admin/student_details_screen.dart';

class PendingAccountsScreen extends StatefulWidget {
  const PendingAccountsScreen({super.key});

  @override
  State<PendingAccountsScreen> createState() => _PendingAccountsScreenState();
}

class _PendingAccountsScreenState extends State<PendingAccountsScreen> {
  // Mock data
  final List<Map<String, dynamic>> pendingStudents = [
    {
      'id': '1',
      'name': 'Ahmed Mohamed',
      'email': 'ahmed@student.edu',
      'phone': '+20 123 456 7890',
      'semester': 3,
      'registeredDate': '2025-01-15',
      'hasIdCard': true,
      'courses': [
        'Data Structures & Algorithms',
        'Web Development',
        'Database Systems',
        'Computer Networks',
        'Operating Systems',
        'Software Engineering',
      ],
    },
    {
      'id': '2',
      'name': 'Sara Ali',
      'email': 'sara@student.edu',
      'phone': '+20 123 456 7891',
      'semester': 2,
      'registeredDate': '2025-01-16',
      'hasIdCard': true,
      'courses': [
        'Data Structures & Algorithms',
        'Web Development',
        'Database Systems',
      ],
    },
    {
      'id': '3',
      'name': 'Omar Hassan',
      'email': 'omar@student.edu',
      'phone': '+20 123 456 7892',
      'semester': 4,
      'registeredDate': '2025-01-17',
      'hasIdCard': true,
      'courses': [
        'Computer Networks',
        'Operating Systems',
        'Software Engineering',
      ],
    },
  ];

  void _removeStudent(String studentId) {
    setState(() {
      pendingStudents.removeWhere((s) => s['id'] == studentId);
    });
  }

  void _showActionDialog(Map<String, dynamic> student, bool isApprove) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(isApprove ? 'Approve Account?' : 'Reject Account?'),
        content: Text(
          isApprove
              ? 'Approve ${student['name']}\'s account?'
              : 'Reject ${student['name']}\'s account? Please provide a reason.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _removeStudent(student['id']);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isApprove ? 'Account approved!' : 'Account rejected!',
                  ),
                  backgroundColor: isApprove ? Colors.green : Colors.red,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isApprove ? Colors.green : Colors.red,
            ),
            child: Text(isApprove ? 'Approve' : 'Reject'),
          ),
        ],
      ),
    );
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
          'Pending Accounts',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
      body: pendingStudents.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle_outline,
                      size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No Pending Accounts',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: pendingStudents.length,
              itemBuilder: (context, index) {
                final student = pendingStudents[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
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
                      ListTile(
                        contentPadding: const EdgeInsets.all(16),
                        leading: CircleAvatar(
                          radius: 30,
                          backgroundColor: const Color(0xFF1E3A8A),
                          child: Text(
                            student['name'].substring(0, 1),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text(
                          student['name'],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Text(student['email']),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(Icons.school,
                                    size: 16, color: Colors.grey[600]),
                                const SizedBox(width: 4),
                                Text('Semester ${student['semester']}'),
                              ],
                            ),
                          ],
                        ),
                        trailing: student['hasIdCard']
                            ? Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.check_circle,
                                        size: 16, color: Colors.green),
                                    SizedBox(width: 4),
                                    Text(
                                      'ID Card',
                                      style: TextStyle(
                                        color: Colors.green,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : null,
                      ),
                      const Divider(height: 1),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => StudentDetailsScreen(
                                        student: student,
                                        onStudentRemoved: _removeStudent,
                                      ),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.visibility_outlined),
                                label: const Text('View Details'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: const Color(0xFF1E3A8A),
                                  side: const BorderSide(
                                      color: Color(0xFF1E3A8A)),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () =>
                                    _showActionDialog(student, true),
                                icon: const Icon(Icons.check),
                                label: const Text('Approve'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            IconButton(
                              onPressed: () =>
                                  _showActionDialog(student, false),
                              icon: const Icon(Icons.close),
                              color: Colors.red,
                              style: IconButton.styleFrom(
                                backgroundColor: Colors.red.withOpacity(0.1),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}