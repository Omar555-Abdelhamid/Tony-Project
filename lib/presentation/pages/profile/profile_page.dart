import 'package:flutter/material.dart';
import 'edit_profile_screen.dart'; // <--- تأكد من إضافة هذا الاستيراد

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  // الألوان المعدلة
  static const Color primaryGreen = Color(0xFF27AE60);
  static const Color secondaryGreen = Color(0xFF2ECC71);
  static const Color lightGreen = Color(0xFF58D68D);
  static const Color veryLightGreen = Color(0xFFABEBC6);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF8F9FA);
  static const Color mediumGray = Color(0xFF6C757D);
  static const Color darkGray = Color(0xFF343A40);
  static const Color textBlack = Color(0xFF212529);

  late TabController _tabController;

  // بيانات المستخدم
  String userName = 'Ahmed Mohamed';
  String userFaculty = 'Faculty of Engineering - Level 3';

  // بيانات المحتوى
  final List<Map<String, dynamic>> materials = [
    {
      'title': 'Introduction to Computer Engineering',
      'code': '120',
      'description': 'Fundamentals of computer systems and programming',
      'type': 'PDF',
      'date': '2024-01-15',
      'color': primaryGreen,
    },
    {
      'title': 'Data Structures Notes',
      'code': '201',
      'description': 'Complete notes on data structures and algorithms',
      'type': 'DOC',
      'date': '2024-01-10',
      'color': secondaryGreen,
    },
    {
      'title': 'Digital Logic Circuits',
      'code': '101',
      'description': 'Basic digital logic and circuit design',
      'type': 'PDF',
      'date': '2024-01-08',
      'color': lightGreen,
    },
  ];

  final List<Map<String, dynamic>> posts = [
    {
      'title': 'Project Update',
      'content': 'Just finished the first phase of our engineering project! 🎉',
      'likes': 24,
      'comments': 8,
      'date': '2 hours ago',
      'hashtags': ['#Engineering', '#Project'],
    },
    {
      'title': 'Study Group',
      'content':
          'Looking for study partners for Computer Engineering exam next week',
      'likes': 15,
      'comments': 12,
      'date': '1 day ago',
      'hashtags': ['#StudyGroup', '#Exam'],
    },
  ];

  final List<Map<String, dynamic>> folders = [
    {
      'name': 'Semester 1',
      'items': 12,
      'color': primaryGreen,
      'icon': Icons.folder,
    },
    {
      'name': 'Projects',
      'items': 8,
      'color': secondaryGreen,
      'icon': Icons.work,
    },
    {
      'name': 'Research',
      'items': 15,
      'color': lightGreen,
      'icon': Icons.search,
    },
    {
      'name': 'Personal',
      'items': 5,
      'color': primaryGreen,
      'icon': Icons.person,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textBlack),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Profile',
          style: TextStyle(
            color: textBlack,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        actions: [
          // زر Edit Profile في الـ AppBar
          IconButton(
            icon: Icon(Icons.edit_outlined, color: primaryGreen),
            onPressed: () {
              // الانتقال لصفحة تعديل البروفايل
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EditProfileScreen(),
                ),
              );
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: primaryGreen,
          labelColor: primaryGreen,
          unselectedLabelColor: mediumGray,
          labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          tabs: const [
            Tab(text: 'Materials'),
            Tab(text: 'Posts'),
            Tab(text: 'Folders'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildMaterialsTab(), _buildPostsTab(), _buildFoldersTab()],
      ),
    );
  }

  Widget _buildMaterialsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // بطاقة المعلومات الشخصية
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: lightGray,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                // الصورة الشخصية
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: primaryGreen,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.person, size: 40, color: white),
                ),
                const SizedBox(height: 16),
                // الاسم
                Text(
                  userName,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: textBlack,
                  ),
                ),
                const SizedBox(height: 4),
                // الكلية
                Text(
                  userFaculty,
                  style: TextStyle(fontSize: 14, color: mediumGray),
                ),
                const SizedBox(height: 16),
                
                // زر Edit Profile كبير
                SizedBox(
                  width: 200,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EditProfileScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryGreen,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.edit, size: 20, color: white),
                        const SizedBox(width: 8),
                        Text(
                          'Edit Profile',
                          style: TextStyle(
                            color: white, 
                            fontSize: 16,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                // الإحصائيات
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem('10', 'Materials', Icons.library_books),
                      _buildStatItem('25', 'Posts', Icons.post_add),
                      _buildStatItem('5', 'Folders', Icons.folder),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // عنوان القسم
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'Course Materials',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textBlack,
              ),
            ),
          ),
          const SizedBox(height: 8),
          // قائمة المواد
          ...materials.map((material) => _buildMaterialCard(material)),
        ],
      ),
    );
  }

  Widget _buildMaterialCard(Map<String, dynamic> material) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: lightGray),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: material['color'],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  material['code'],
                  style: TextStyle(
                    color: white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    material['title'],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: textBlack,
                      fontSize: 16,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    material['description'],
                    style: TextStyle(color: mediumGray, fontSize: 14),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: veryLightGreen,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          material['type'],
                          style: TextStyle(
                            color: primaryGreen,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        material['date'],
                        style: TextStyle(color: mediumGray, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // بطاقة المعلومات الشخصية للمشاركات
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: lightGray,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: primaryGreen,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.person, size: 30, color: white),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: textBlack,
                        ),
                      ),
                      Text(
                        userFaculty,
                        style: TextStyle(fontSize: 14, color: mediumGray),
                      ),
                    ],
                  ),
                ),
                // زر Edit صغير في صفحة Posts
                IconButton(
                  icon: Icon(Icons.edit, color: primaryGreen),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EditProfileScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // قائمة المشاركات
          ...posts.map((post) => _buildPostCard(post)),
        ],
      ),
    );
  }

  Widget _buildPostCard(Map<String, dynamic> post) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: lightGray),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              post['title'],
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: textBlack,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              post['content'],
              style: TextStyle(color: darkGray, fontSize: 14),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: (post['hashtags'] as List<String>).map((tag) {
                return Chip(
                  label: Text(
                    tag,
                    style: TextStyle(color: primaryGreen, fontSize: 12),
                  ),
                  backgroundColor: veryLightGreen,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.favorite_border, color: mediumGray, size: 18),
                const SizedBox(width: 4),
                Text(
                  '${post['likes']}',
                  style: TextStyle(color: mediumGray, fontSize: 14),
                ),
                const SizedBox(width: 16),
                Icon(Icons.comment, color: mediumGray, size: 18),
                const SizedBox(width: 4),
                Text(
                  '${post['comments']}',
                  style: TextStyle(color: mediumGray, fontSize: 14),
                ),
                const Spacer(),
                Text(
                  post['date'],
                  style: TextStyle(color: mediumGray, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFoldersTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // بطاقة المعلومات الشخصية للمجلدات
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: lightGray,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: primaryGreen,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.person, size: 30, color: white),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            userName,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: textBlack,
                            ),
                          ),
                          Text(
                            userFaculty,
                            style: TextStyle(fontSize: 14, color: mediumGray),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // زر Edit Profile في صفحة Folders
                SizedBox(
                  width: 180,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EditProfileScreen(),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      side: BorderSide(color: primaryGreen),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.edit, size: 16, color: primaryGreen),
                        const SizedBox(width: 8),
                        Text(
                          'Edit Profile',
                          style: TextStyle(color: primaryGreen),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // إحصائيات سريعة
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildFolderStat('4', 'Folders'),
                    _buildFolderStat('40', 'Items'),
                    _buildFolderStat('12.5', 'GB Used'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // شبكة المجلدات
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.2,
            ),
            itemCount: folders.length,
            itemBuilder: (context, index) {
              final folder = folders[index];
              return _buildFolderCard(folder);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFolderCard(Map<String, dynamic> folder) {
    return Container(
      decoration: BoxDecoration(
        color: folder['color'].withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: folder['color'].withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(folder['icon'], size: 32, color: folder['color']),
          const SizedBox(height: 8),
          Text(
            folder['name'],
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: textBlack,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            '${folder['items']} items',
            style: TextStyle(color: mediumGray, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String count, String label, IconData icon) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: primaryGreen.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: primaryGreen, size: 20),
        ),
        const SizedBox(height: 8),
        Text(
          count,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: textBlack,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontSize: 10, color: mediumGray)),
      ],
    );
  }

  Widget _buildFolderStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: primaryGreen,
          ),
        ),
        Text(label, style: TextStyle(fontSize: 12, color: mediumGray)),
      ],
    );
  }
}