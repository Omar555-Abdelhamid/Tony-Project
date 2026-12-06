import 'package:flutter/material.dart';
import 'student_management_screen.dart'; // ✅ أضف هذا الاستيراد

class AllStudentsScreen extends StatefulWidget {
  const AllStudentsScreen({super.key});

  @override
  State<AllStudentsScreen> createState() => _AllStudentsScreenState();
}

class _AllStudentsScreenState extends State<AllStudentsScreen> {
  final _searchController = TextEditingController();
  String _selectedFilter = 'All';

  // Mock data
  final List<Map<String, dynamic>> allStudents = [
    {
      'id': '1',
      'name': 'Ahmed Mohamed',
      'email': 'ahmed@student.edu',
      'phone': '+20 123 456 7890',
      'semester': 3,
      'status': 'Active',
      'registrationDate': '2025-01-15',
      'courses': [
        'Data Structures & Algorithms',
        'Web Development',
        'Database Systems',
      ],
    },
    {
      'id': '2',
      'name': 'Sara Ali',
      'email': 'sara@student.edu',
      'phone': '+20 123 456 7891',
      'semester': 2,
      'status': 'Active',
      'registrationDate': '2025-01-16',
      'courses': [
        'Web Development',
        'Database Systems',
        'Computer Networks',
      ],
    },
    {
      'id': '3',
      'name': 'Omar Hassan',
      'email': 'omar@student.edu',
      'phone': '+20 123 456 7892',
      'semester': 4,
      'status': 'Blocked',
      'registrationDate': '2025-01-17',
      'courses': [
        'Data Structures & Algorithms',
        'Operating Systems',
        'Software Engineering',
      ],
    },
    {
      'id': '4',
      'name': 'Fatma Ibrahim',
      'email': 'fatma@student.edu',
      'phone': '+20 123 456 7893',
      'semester': 1,
      'status': 'Active',
      'registrationDate': '2025-01-18',
      'courses': [
        'Web Development',
        'Database Systems',
      ],
    },
    {
      'id': '5',
      'name': 'Youssef Khaled',
      'email': 'youssef@student.edu',
      'phone': '+20 123 456 7894',
      'semester': 3,
      'status': 'Active',
      'registrationDate': '2025-01-19',
      'courses': [
        'Data Structures & Algorithms',
        'Machine Learning',
        'Artificial Intelligence',
      ],
    },
  ];

  List<Map<String, dynamic>> get filteredStudents {
    var filtered = allStudents;
    
    if (_selectedFilter != 'All') {
      filtered = filtered
          .where((s) => s['status'] == _selectedFilter)
          .toList();
    }
    
    if (_searchController.text.isNotEmpty) {
      filtered = filtered
          .where((s) =>
              s['name']
                  .toLowerCase()
                  .contains(_searchController.text.toLowerCase()) ||
              s['email']
                  .toLowerCase()
                  .contains(_searchController.text.toLowerCase()))
          .toList();
    }
    
    return filtered;
  }

  void _handleBlockUnblock(Map<String, dynamic> student, bool isBlock) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isBlock ? 'Block Student?' : 'Unblock Student?'),
        content: Text(
          isBlock 
            ? 'Are you sure you want to block ${student['name']}?'
            : 'Are you sure you want to unblock ${student['name']}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                student['status'] = isBlock ? 'Blocked' : 'Active';
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isBlock ? 'Student blocked successfully' : 'Student unblocked successfully'
                  ),
                  backgroundColor: isBlock ? Colors.orange : Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isBlock ? Colors.orange : Colors.green,
            ),
            child: Text(isBlock ? 'Block' : 'Unblock'),
          ),
        ],
      ),
    );
  }

  void _handleDelete(Map<String, dynamic> student) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Student?'),
        content: Text('Are you sure you want to delete ${student['name']}? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                allStudents.removeWhere((s) => s['id'] == student['id']);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Student deleted successfully'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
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
          'All Students',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        children: [
          // Search and Filter Section
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              children: [
                // Search Bar
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search by name or email...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                
                // Filter Chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip('All'),
                      const SizedBox(width: 8),
                      _buildFilterChip('Active'),
                      const SizedBox(width: 8),
                      _buildFilterChip('Blocked'),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Students List
          Expanded(
            child: filteredStudents.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off,
                            size: 80, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          'No students found',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredStudents.length,
                    itemBuilder: (context, index) {
                      final student = filteredStudents[index];
                      final isBlocked = student['status'] == 'Blocked';
                      
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: isBlocked
                              ? Border.all(color: Colors.red.withOpacity(0.3))
                              : null,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16),
                          leading: CircleAvatar(
                            radius: 28,
                            backgroundColor: isBlocked
                                ? Colors.red.withOpacity(0.1)
                                : const Color(0xFF1E3A8A).withOpacity(0.1),
                            child: Text(
                              student['name'].substring(0, 1),
                              style: TextStyle(
                                color: isBlocked
                                    ? Colors.red
                                    : const Color(0xFF1E3A8A),
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text(
                            student['name'],
                            style: const TextStyle(
                              fontSize: 16,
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
                                      size: 14, color: Colors.grey[600]),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Semester ${student['semester']}',
                                    style: TextStyle(fontSize: 13),
                                  ),
                                  const SizedBox(width: 12),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isBlocked
                                          ? Colors.red.withOpacity(0.1)
                                          : Colors.green.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      student['status'],
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: isBlocked
                                            ? Colors.red
                                            : Colors.green,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: PopupMenuButton(
                            icon: const Icon(Icons.more_vert),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: 'edit',
                                child: Row(
                                  children: [
                                    Icon(Icons.edit_outlined,
                                        color: Color(0xFF1E3A8A)),
                                    SizedBox(width: 12),
                                    Text('Edit'),
                                  ],
                                ),
                              ),
                              PopupMenuItem(
                                value: isBlocked ? 'unblock' : 'block',
                                child: Row(
                                  children: [
                                    Icon(
                                      isBlocked
                                          ? Icons.check_circle_outline
                                          : Icons.block,
                                      color: isBlocked
                                          ? Colors.green
                                          : Colors.orange,
                                    ),
                                    const SizedBox(width: 12),
                                    Text(isBlocked ? 'Unblock' : 'Block'),
                                  ],
                                ),
                              ),
                              const PopupMenuItem(
                                value: 'delete',
                                child: Row(
                                  children: [
                                    Icon(Icons.delete_outline,
                                        color: Colors.red),
                                    SizedBox(width: 12),
                                    Text('Delete'),
                                  ],
                                ),
                              ),
                            ],
                            onSelected: (value) {
                              if (value == 'edit') {
                                // ✅ الانتقال لصفحة Student Management
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => StudentManagementScreen(student: student),
                                  ),
                                );
                              } else if (value == 'block' || value == 'unblock') {
                                _handleBlockUnblock(student, value == 'block');
                              } else if (value == 'delete') {
                                _handleDelete(student);
                              }
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedFilter = label;
        });
      },
      backgroundColor: Colors.grey[100],
      selectedColor: const Color(0xFF1E3A8A).withOpacity(0.1),
      labelStyle: TextStyle(
        color: isSelected ? const Color(0xFF1E3A8A) : Colors.grey[700],
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected ? const Color(0xFF1E3A8A) : Colors.transparent,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}