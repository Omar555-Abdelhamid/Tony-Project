// lib/home_page.dart
import 'package:flutter/material.dart';
import 'package:mat_app/presentation/pages/profile/profile_page.dart';
import 'package:share_plus/share_plus.dart';
import 'package:mat_app/presentation/pages/upload/upload_page.dart';
import 'package:mat_app/presentation/pages/home/courses_page.dart';
import 'search_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // --- 🎨 Color Palette ---
  final Color kPrimaryColor = const Color(0xFF1E1E1E);
  final Color kSecondaryColor = const Color(0xFF5F5F5F);
  final Color kAccentColor = const Color(0xFFD6EADF);
  final Color kCardBgColor = const Color(0xFFFFFFFF);
  final Color kBackgroundColor = const Color(0xFFF8F9FA);

  // Bottom Navigation Bar index
  int _bottomNavIndex =
      0; // ده اللي بيحدد أي صفحة ظاهرة حالياً (0 للـ Home، 1 للـ Search، وهكذا)

  // <--- إضافة: متغيرات حالة للإعجابات (لكل بوست)
  final Map<int, bool> _isLiked = {};

  // <--- التعديل الأهم هنا: قائمة الـ Widgets الفعلية للـ BottomNavigationBar
  final List<Widget> _widgetOptions = <Widget>[
    // غيرت الاسم من _actualWidgetOptions لـ _widgetOptions ليتوافق مع الأمثلة
    // Index 0: محتوى الصفحة الرئيسية نفسه (CustomScrollView)
    // لاحظي أننا لن نضع هنا Widget آخر، بل سنستخدم دالة _buildHomePageBody() مباشرة في الـ body
    // لذا يمكن وضع Placeholder هنا، أو صفحة مستقلة لمحتوى الـ Home لو فصلتيها تماماً
    const Center(
      child: Text(
        "This is the Home tab content, loaded via _buildHomePageBody()",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 18, color: Colors.black54),
      ),
    ),

    // Index 1: صفحة البحث الفعلية
    const SearchPage(), // <--- هنا نضع الـ SearchPage التي أنشأتيها في ملفها الخاص
    // Index 2: صفحة الكورسات المدمجة
    const CoursesPage(),

    // Index 3: صفحة البروفايل
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      // <--- التعديل هنا: الـ body الآن يعتمد على _bottomNavIndex
      // إذا كان _bottomNavIndex == 0 (صفحة الرئيسية)، نعرض الـ CustomScrollView الخاص بالـ Home
      // وإلا، نعرض الصفحة المقابلة من قائمة _widgetOptions
      body: _bottomNavIndex == 0
          ? _buildHomePageBody() // عندما يكون المؤشر 0، اعرض الـ CustomScrollView للـ Home Page
          : _widgetOptions.elementAt(
              _bottomNavIndex,
            ), // وإلا، اعرض الصفحة المقابلة من القائمة

      floatingActionButton: _buildFloatingActionButton(),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      extendBody: true,
    );
  }

  // <--- إضافة: دالة جديدة لبناء محتوى الصفحة الرئيسية (body)
  // هذا لتمكين الـ BottomNavigationBar من التبديل بين محتوى الـ Home والصفحات الأخرى
  Widget _buildHomePageBody() {
    return CustomScrollView(
      slivers: [
        // 1) Header (شريط البحث وزر البروفايل)
        _buildHeaderSliver(),

        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // 2) Horizontal Scroll - Suggested / Trending
              _buildSectionTitle("Trending Now"),
              _buildTrendingCarousel(),
              const SizedBox(height: 25),

              _buildSectionTitle("For You"),
              // سيتم عرض البوستات هنا
            ],
          ),
        ),

        // Main Feed Posts
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              // عرض أنواع مختلفة من البوستات هنا كمثال
              if (index % 3 == 0) {
                return _buildTextPost(index); // بوست كتابة
              } else if (index % 3 == 1) {
                return _buildFilePost(index); // بوست ملف
              } else {
                return _buildImagePost(index); // بوست صورة
              }
            },
            childCount: 15, // عدد افتراضي للبوستات
          ),
        ),
        const SliverPadding(
          padding: EdgeInsets.only(bottom: 100),
        ), // مسافة لزر الـ FAB
      ],
    );
  }

  // --- UI Components ---

  SliverAppBar _buildHeaderSliver() {
    return SliverAppBar(
      floating: true,
      snap: true,
      backgroundColor: kBackgroundColor,
      elevation: 0,
      toolbarHeight: 80, // ارتفاع كافي لشريط البحث
      title: InkWell(
        // <--- تحويل شريط البحث إلى زر عند الضغط عليه يفتح صفحة البحث
        onTap: () {
          // بدلاً من تغيير الـ _bottomNavIndex هنا، نفتح الـ SearchPage باستخدام Navigator
          // أو يمكننا تغيير الـ _bottomNavIndex إلى 1 (SearchPage)
          setState(() {
            _bottomNavIndex =
                1; // هذا سيفتح صفحة البحث عبر الـ BottomNavigationBar
          });
        },
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            color: kCardBgColor,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              const SizedBox(width: 15),
              Icon(Icons.search, color: kSecondaryColor),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  "Search materials, folders, students...",
                  style: TextStyle(color: kSecondaryColor, fontSize: 14),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(
              "https://i.pravatar.cc/150?img=11",
            ), // صورة بروفايل وهمية
            backgroundColor: kAccentColor,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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

  Widget _buildTrendingCarousel() {
    return SizedBox(
      height: 120, // ارتفاع ثابت للكروت
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 5, // 5 كروت افتراضية
        itemBuilder: (context, index) {
          return _buildTrendingCard(index);
        },
      ),
    );
  }

  Widget _buildTrendingCard(int index) {
    List<Map<String, dynamic>> items = [
      {
        'title': 'Physics Ch.5',
        'icon': Icons.lightbulb_outline,
        'subtitle': 'Trending',
      },
      {'title': 'Calculus Notes', 'icon': Icons.notes, 'subtitle': 'New Files'},
      {
        'title': 'AI Lectures',
        'icon': Icons.laptop_mac,
        'subtitle': 'Highlights',
      },
      {
        'title': 'Chemistry Lab',
        'icon': Icons.science_outlined,
        'subtitle': 'Popular',
      },
      {
        'title': 'Web Dev Basics',
        'icon': Icons.web_asset,
        'subtitle': 'Recent',
      },
    ];
    final item = items[index];

    return Container(
      width: 150, // عرض ثابت للكارد
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kCardBgColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: kAccentColor.withOpacity(0.3), // Shadow خفيف أخضر فاتح
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(item['icon'], size: 28, color: kPrimaryColor),
          Text(
            item['title'],
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: kPrimaryColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            item['subtitle'],
            style: TextStyle(fontSize: 12, color: kSecondaryColor),
          ),
        ],
      ),
    );
  }

  // --- Main Feed Posts ---
  // تم تحديث هذه الدالة بالحل الأخير لمشكلة التجاوز (Overflow)
  Widget _buildPostHeader({
    required String userName,
    required String userYear,
    required String timeAgo,
    String? path,
    String? contentTypeLabel, // إضافة نوع المحتوى هنا
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment:
              CrossAxisAlignment.start, // Align items to the start
          children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(
                "https://i.pravatar.cc/150?img=${userName.length}",
              ),
              backgroundColor: kAccentColor,
            ),
            const SizedBox(width: 10),
            Expanded(
              // Expanded هنا مهم جداً لإعطاء مساحة لكل العمود
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Row داخلي لاسم المستخدم والسنة ونوع المحتوى
                  Row(
                    children: [
                      // جزء الاسم والسنة (يمكن أن يتجاوز)
                      Flexible(
                        // <--- استخدام Flexible لضمان المرونة
                        child: Text(
                          "$userName ($userYear)", // دمج الاسم والسنة هنا لتبسيط التحكم
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: kPrimaryColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (contentTypeLabel != null) ...[
                        const SizedBox(width: 8),
                        // ملصق نوع المحتوى (يمكن أن يتجاوز أيضًا)
                        Flexible(
                          // <--- استخدام Flexible أيضًا للملصق
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              contentTypeLabel,
                              style: TextStyle(
                                fontSize: 10,
                                color: kSecondaryColor,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  Text(
                    timeAgo,
                    style: TextStyle(fontSize: 11, color: kSecondaryColor),
                  ),
                ],
              ),
            ),
            // زر النقاط الثلاث (More Options)
            IconButton(
              icon: Icon(Icons.more_vert, color: kSecondaryColor, size: 20),
              onPressed: () {
                _showMoreOptions(context); // استدعاء دالة لعرض الخيارات
              },
            ),
          ],
        ),
        if (path != null) ...[
          const SizedBox(height: 8),
          Text(path, style: TextStyle(fontSize: 10, color: kSecondaryColor)),
        ],
        const SizedBox(height: 10),
      ],
    );
  }

  // <--- تعديل: إضافة index لتتبع حالة الإعجاب لكل بوست
  Widget _buildPostInteractions(int postIndex) {
    // تحديد ما إذا كان البوست معجبًا به أم لا
    bool isCurrentPostLiked = _isLiked[postIndex] ?? false;

    return Column(
      children: [
        const Divider(height: 1, color: Colors.grey),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // زر Like - تم تعديله ليشبه LinkedIn
              _buildInteractionButton(
                isCurrentPostLiked
                    ? Icons.thumb_up
                    : Icons.thumb_up_alt_outlined, // تغيير الأيقونة
                "Like",
                () {
                  setState(() {
                    _isLiked[postIndex] =
                        !isCurrentPostLiked; // تبديل حالة الإعجاب
                  });
                  _handleLike(
                    postIndex,
                    _isLiked[postIndex]!,
                  ); // تمرير حالة الإعجاب الجديدة
                },
                color: isCurrentPostLiked
                    ? kPrimaryColor
                    : kSecondaryColor, // تغيير اللون
              ),
              // زر Comment
              _buildInteractionButton(Icons.chat_bubble_outline, "Comment", () {
                _showCommentsBottomSheet(context); // عرض ورقة التعليقات السفلية
              }),
              // زر Report
              _buildInteractionButton(Icons.flag_outlined, "Report", () {
                _handleReport(); // وظيفة التعامل مع الإبلاغ
              }),
              // زر Share
              _buildInteractionButton(Icons.share_outlined, "Share", () {
                // <--- تعديل: استدعاء دالة المشاركة مع محتوى افتراضي
                _sharePost(
                  "Check out this awesome post! #FlutterApp",
                  "https://www.example.com/post/$postIndex", // رابط افتراضي للبوست
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  // تم تعديل هذه الدالة لاستقبال onPressed Callback ولون مخصص
  Widget _buildInteractionButton(
    IconData icon,
    String label,
    VoidCallback onPressed, {
    Color? color, // <--- إضافة: معامل اختياري للون الأيقونة والنص
  }) {
    return Expanded(
      child: InkWell(
        onTap: onPressed, // استخدام onPressed الجديد
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 20,
                color: color ?? kSecondaryColor,
              ), // استخدام اللون المخصص أو اللون الثانوي
              const SizedBox(width: 6),
              Text(
                label.split(
                  ' ',
                )[0], // عرض الكلمة الأولى فقط (Like, Comment, etc.)
                style: TextStyle(
                  fontSize: 12,
                  color: color ?? kSecondaryColor,
                ), // استخدام اللون المخصص أو اللون الثانوي
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPostCardWrapper({required Widget child}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
      child: child,
    );
  }

  // A) Text Post
  Widget _buildTextPost(int index) {
    return _buildPostCardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPostHeader(
            userName: "Ahmed Hassan",
            userYear: "3rd Year CS",
            timeAgo: "1 hour ago",
            path: "General > Discussions",
            contentTypeLabel: "Text Post",
          ),
          Text(
            "Hello everyone! Just finished reviewing Chapter 5 in Data Structures. Any good resources for advanced algorithms?",
            style: TextStyle(fontSize: 14, height: 1.5, color: kPrimaryColor),
          ),
          _buildPostInteractions(index), // <--- تمرير الـ index
        ],
      ),
    );
  }

  // B) File Post (PDF Example)
  Widget _buildFilePost(int index) {
    return _buildPostCardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPostHeader(
            userName: "Nour Emad",
            userYear: "2nd Year Engineering",
            timeAgo: "3 hours ago",
            path: "Math > Calculus I > Lectures",
            contentTypeLabel: "File (PDF)",
          ),
          Text(
            "Attached are my summarized notes for Calculus I, covering limits and derivatives. Hope they help!",
            style: TextStyle(fontSize: 14, height: 1.5, color: kPrimaryColor),
          ),
          const SizedBox(height: 10),
          // Professional File Card
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kBackgroundColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.picture_as_pdf,
                    color: Colors.red,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Calculus_Summary_Ch1-3.pdf",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: kPrimaryColor,
                        ),
                      ),
                      Text(
                        "3.2 MB • 24 Pages",
                        style: TextStyle(fontSize: 12, color: kSecondaryColor),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.download_outlined, color: kPrimaryColor),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Downloading file...")),
                    );
                    // هنا يمكنك إضافة منطق تنزيل الملف
                  },
                ),
              ],
            ),
          ),
          _buildPostInteractions(index), // <--- تمرير الـ index
        ],
      ),
    );
  }

  // C) Image Post
  Widget _buildImagePost(int index) {
    return _buildPostCardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPostHeader(
            userName: "Sara Yasser",
            userYear: "1st Year Medicine",
            timeAgo: "5 hours ago",
            path: "Biology > Anatomy > Images",
            contentTypeLabel: "Image Post",
          ),
          Text(
            "This diagram really helped me understand the circulatory system! Sharing for everyone. #Biology #Anatomy",
            style: TextStyle(fontSize: 14, height: 1.5, color: kPrimaryColor),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              "https://picsum.photos/600/400?random=$index", // صورة عشوائية
              fit: BoxFit.cover,
              width: double.infinity,
              height: 200,
            ),
          ),
          _buildPostInteractions(index), // <--- تمرير الـ index
        ],
      ),
    );
  }

  // --- Floating Action Button ---
  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () {
        // الانتقال إلى صفحة Upload
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const UploadPage()),
        );
      },
      backgroundColor: kPrimaryColor, // زر أسود دائري
      child: const Icon(Icons.add, color: Colors.white, size: 30),
    );
  }

  // --- Bottom Navigation Bar ---
  Widget _buildBottomNavigationBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      color: kCardBgColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          _buildNavItem(Icons.home_outlined, 0, 'Home', () {
            setState(() => _bottomNavIndex = 0);
          }),
          _buildNavItem(Icons.search, 1, 'Search', () {
            setState(
              () => _bottomNavIndex = 1,
            ); // <--- سيغير الـ _bottomNavIndex لـ 1 (SearchPage)
          }),
          const SizedBox(width: 48), // مسافة لزر الـ FAB
          // <--- التغيير هنا: أيقونة "Courses" بدلاً من "Notifications"
          _buildNavItem(Icons.book_outlined, 2, 'Courses', () {
            setState(() => _bottomNavIndex = 2);
          }),
          _buildNavItem(Icons.person_outline, 3, 'Profile', () {
            setState(() => _bottomNavIndex = 3);
          }),
        ],
      ),
    );
  }

  // تم تعديل هذه الدالة لاستقبال onPressed Callback
  Widget _buildNavItem(
    IconData icon,
    int index,
    String label,
    VoidCallback onPressed,
  ) {
    return IconButton(
      icon: Icon(
        icon,
        color: _bottomNavIndex == index ? kPrimaryColor : kSecondaryColor,
        size: 28,
      ),
      onPressed: onPressed, // استخدام onPressed الجديد
      tooltip: label,
    );
  }

  // --- Functions for Interaction Buttons ---

  // <--- تعديل: إضافة postIndex و isLiked جديدين لدالة الإعجاب
  void _handleLike(int postIndex, bool isLiked) {
    if (isLiked) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Post $postIndex Liked!")));
      print("Post $postIndex liked!");
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Post $postIndex Unliked!")));
      print("Post $postIndex unliked!");
    }
    // TODO: أضف هنا منطق الإعجاب الفعلي (مثل تحديث قاعدة البيانات)
    // في تطبيق حقيقي، سترسل هذه المعلومات إلى الخادم.
  }

  void _showCommentsBottomSheet(BuildContext context) {
    // TODO: أضف هنا منطق عرض ورقة التعليقات السفلية (BottomSheet)
    // أو الانتقال إلى صفحة تعليقات مخصصة.
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // لتجنب تجاوز لوحة المفاتيح
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            height:
                MediaQuery.of(context).size.height *
                0.7, // 70% من ارتفاع الشاشة
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: kCardBgColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "Comments",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kPrimaryColor,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    itemCount: 5, // عدد افتراضي للتعليقات
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(
                            "https://i.pravatar.cc/150?img=${10 + index}",
                          ),
                        ),
                        title: Text(
                          "User Name ${index + 1}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: kPrimaryColor,
                          ),
                        ),
                        subtitle: Text(
                          "This is a sample comment ${index + 1}.",
                          style: TextStyle(color: kSecondaryColor),
                        ),
                        trailing: Icon(
                          Icons.favorite_border,
                          size: 18,
                          color: kSecondaryColor,
                        ),
                      );
                    },
                  ),
                ),
                const Divider(),
                // مربع إدخال التعليق
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Add a comment...",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: BorderSide.none,
                          ),
                          fillColor: Colors.grey[100],
                          filled: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: Icon(Icons.send, color: kPrimaryColor),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Comment sent!")),
                        );
                        // TODO: أضف منطق إرسال التعليق
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
    print("Comments button tapped!");
  }

  void _handleReport() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Post Reported!")));
    // TODO: أضف هنا منطق الإبلاغ (مثل إرسال تقرير إلى الخادم)
    print("Post reported!");
  }

  // <--- تعديل: دالة المشاركة لاستخدام share_plus
  void _sharePost(String text, String url) {
    try {
      Share.share('$text\n$url');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Share sheet opened!")));
      print('Share sheet opened for: $text');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error: Could not open share sheet")),
      );
      print('Error sharing: $e');
    }
  }

  void _showMoreOptions(BuildContext context) {
    // TODO: أضف هنا منطق عرض قائمة خيارات إضافية للمنشور
    // يمكن أن تكون BottomSheet أو AlertDialog أو PopupMenuButton
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.bookmark_border),
                title: const Text("Save Post"),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text("Post Saved!")));
                  print("Save Post tapped!");
                },
              ),
              ListTile(
                leading: const Icon(Icons.hide_source_outlined),
                title: const Text("Hide Post"),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text("Post Hidden!")));
                  print("Hide Post tapped!");
                },
              ),
              ListTile(
                leading: const Icon(Icons.person_remove_alt_1_outlined),
                title: const Text("Unfollow User"),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("User Unfollowed!")),
                  );
                  print("Unfollow User tapped!");
                },
              ),
              ListTile(
                leading: const Icon(Icons.report_outlined, color: Colors.red),
                title: const Text(
                  "Report Post",
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _handleReport(); // إعادة استخدام دالة الإبلاغ
                },
              ),
            ],
          ),
        );
      },
    );
    print("More options button tapped!");
  }
}
