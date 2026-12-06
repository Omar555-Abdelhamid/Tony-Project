// lib/home_page.dart
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../upload/upload_page.dart';
import 'courses_page.dart';
import 'search_page.dart';
import '../profile/profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // --- 🎨 لوحة الألوان الجديدة والمحدثة بناءً على صورتكِ ---
  final Color kMintGreen = const Color(0xFFC7E8CA);
  final Color kOffWhite = const Color(0xFFF9F9F9);
  final Color kSoftBlack = const Color(0xFF222222);
  final Color kCharcoal = const Color(0xFF333333);
  final Color kTextDark = const Color(0xFF111111);
  final Color kTextLight = const Color(0xFF666666);
  final Color kSuccessGreen = const Color(0xFF8FD694);
  final Color kErrorRed = const Color(0xFFF06C6C);

  // إعادة تعريف الألوان الرئيسية
  final Color kPrimaryColor = const Color(0xFF111111);
  final Color kSecondaryColor = const Color(0xFF666666);
  final Color kAccentColor = const Color(0xFFC7E8CA);
  final Color kCardBgColor = const Color(0xFFFFFFFF);
  final Color kBackgroundColor = const Color(0xFFF9F9F9);

  int _bottomNavIndex = 0;
  final Map<int, bool> _isLiked = {};
  final List<String> _comments = [];
  final TextEditingController _commentController = TextEditingController();
  
  // 🆕 متغيرات جديدة للكومنتات
  final Map<int, bool> _isCommentLiked = {};
  final Map<int, int> _commentLikesCount = {};

  late List<Widget> _widgetOptions;

  @override
  void initState() {
    super.initState();
    
    // 🆕 إضافة كومنتات وهمية مبدئية
    _comments.addAll([
      "Great post! Really helped me understand the topic.",
      "Thanks for sharing this information.",
      "I have a question about one of the points you made.",
      "Can you provide more resources on this subject?",
      "This is very insightful, looking forward to more posts like this!",
      "I disagree with some parts, let's discuss.",
      "Where can I find more details about this?",
      "This post motivated me to study harder!",
    ]);

    // 🆕 تعيين لايكات عشوائية للكومنتات
    for (int i = 0; i < _comments.length; i++) {
      _isCommentLiked[i] = i % 3 == 0; // كل كومنت ثالث بيكون معمل عليه لايك
      _commentLikesCount[i] = i + 1; // عدد لايكات عشوائي
    }

    _widgetOptions = <Widget>[
      const Center(
        child: Text(
          "This is the Home tab content, loaded via _buildHomePageBody()",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            color: Color(0xFF666666),
          ),
        ),
      ),
      Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: kOffWhite,
            appBar: AppBar(
              backgroundColor: kOffWhite,
              elevation: 0,
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: kTextDark),
                onPressed: () {
                  setState(() {
                    _bottomNavIndex = 0;
                  });
                },
              ),
              title: Text(
                'Search',
                style: TextStyle(color: kTextDark, fontWeight: FontWeight.bold),
              ),
            ),
            body: const SearchPage(),
          );
        },
      ),
      const CoursesPage(),
     const ProfilePage(),
    ];
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kOffWhite,
      body: _bottomNavIndex == 0
          ? _buildHomePageBody()
          : _widgetOptions.elementAt(_bottomNavIndex),
      floatingActionButton: _buildFloatingActionButton(),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      extendBody: true,
    );
  }

  Widget _buildHomePageBody() {
    return CustomScrollView(
      slivers: [
        _buildHeaderSliver(),
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              _buildSectionTitle("Trending Now"),
              _buildTrendingCarousel(),
              const SizedBox(height: 25),
              _buildSectionTitle("For You"),
            ],
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            if (index % 3 == 0) {
              return _buildTextPost(index);
            } else if (index % 3 == 1) {
              return _buildFilePost(index);
            } else {
              return _buildImagePost(index);
            }
          }, childCount: 15),
        ),
        const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
      ],
    );
  }

  SliverAppBar _buildHeaderSliver() {
    return SliverAppBar(
      automaticallyImplyLeading: false,
      floating: true,
      snap: true,
      backgroundColor: kOffWhite,
      elevation: 0,
      toolbarHeight: 80,
      title: InkWell(
        onTap: () {
          setState(() {
            _bottomNavIndex = 1;
          });
        },
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            color: kCardBgColor,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: kOffWhite.withOpacity(0.8)),
            boxShadow: [
              BoxShadow(
                color: kTextDark.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              const SizedBox(width: 15),
              Icon(Icons.search, color: kTextLight),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  "Search materials, folders, students...",
                  style: TextStyle(
                    color: kTextLight,
                    fontSize: 14,
                  ),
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
            backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=11"),
            backgroundColor: kMintGreen.withOpacity(0.7),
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
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: kTextDark,
        ),
      ),
    );
  }

  Widget _buildTrendingCarousel() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 5,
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
        'color': kMintGreen.withOpacity(0.7),
      },
      {
        'title': 'Calculus Notes',
        'icon': Icons.notes,
        'subtitle': 'New Files',
        'color': kMintGreen.withOpacity(0.5),
      },
      {
        'title': 'AI Lectures',
        'icon': Icons.laptop_mac,
        'subtitle': 'Highlights',
        'color': kMintGreen.withOpacity(0.9),
      },
      {
        'title': 'Chemistry Lab',
        'icon': Icons.science_outlined,
        'subtitle': 'Popular',
        'color': kMintGreen.withOpacity(0.6),
      },
      {
        'title': 'Web Dev Basics',
        'icon': Icons.web_asset,
        'subtitle': 'Recent',
        'color': kMintGreen.withOpacity(0.8),
      },
    ];
    final item = items[index];

    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: item['color'],
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: kTextDark.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(item['icon'], size: 28, color: kTextDark),
          Text(
            item['title'],
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: kTextDark,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            item['subtitle'],
            style: TextStyle(
              fontSize: 12,
              color: kTextLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostHeader({
    required String userName,
    required String userYear,
    required String timeAgo,
    String? path,
    String? contentTypeLabel,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(
                "https://i.pravatar.cc/150?img=${userName.length}",
              ),
              backgroundColor: kMintGreen.withOpacity(0.7),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          "$userName ($userYear)",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: kTextDark,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (contentTypeLabel != null) ...[
                        const SizedBox(width: 8),
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: kMintGreen.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              contentTypeLabel,
                              style: TextStyle(
                                fontSize: 10,
                                color: kTextDark,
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
                    style: TextStyle(
                      fontSize: 11,
                      color: kTextLight,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.more_vert,
                color: kTextLight,
                size: 20,
              ),
              onPressed: () {
                _showMoreOptions(context);
              },
            ),
          ],
        ),
        if (path != null) ...[
          const SizedBox(height: 8),
          Text(
            path,
            style: TextStyle(
              fontSize: 10,
              color: kTextLight.withOpacity(0.8),
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildPostInteractions(int postIndex) {
    bool isCurrentPostLiked = _isLiked[postIndex] ?? false;

    return Column(
      children: [
        Divider(
          height: 1,
          color: kTextLight.withOpacity(0.2),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildInteractionButton(
                isCurrentPostLiked ? Icons.favorite : Icons.favorite_border,
                "Like",
                () {
                  setState(() {
                    _isLiked[postIndex] = !isCurrentPostLiked;
                  });
                  _handleLike(postIndex, _isLiked[postIndex]!);
                },
                color: isCurrentPostLiked ? kErrorRed : kTextLight,
              ),
              _buildInteractionButton(Icons.chat_bubble_outline, "Comment", () {
                _showCommentsBottomSheet(context);
              }, color: kTextLight),
              _buildInteractionButton(Icons.flag_outlined, "Report", () {
                _showReportBottomSheet(context);
              }, color: kTextLight),
              _buildInteractionButton(Icons.share_outlined, "Share", () {
                _sharePost(
                  "Check out this awesome post! #FlutterApp",
                  "https://www.example.com/post/$postIndex",
                );
              }, color: kTextLight),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInteractionButton(
    IconData icon,
    String label,
    VoidCallback onPressed, {
    Color? color,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: color ?? kTextLight),
              const SizedBox(width: 6),
              Text(
                label.split(' ')[0],
                style: TextStyle(fontSize: 12, color: color ?? kTextLight),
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
            color: kTextDark.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(
          color: kMintGreen.withOpacity(0.2),
        ),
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
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: kTextDark,
            ),
          ),
          _buildPostInteractions(index),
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
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: kTextDark,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kOffWhite,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: kMintGreen.withOpacity(0.3),
              ),
              boxShadow: [
                BoxShadow(
                  color: kTextDark.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: kErrorRed.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.picture_as_pdf,
                    color: kErrorRed.withOpacity(0.8),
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
                          color: kTextDark,
                        ),
                      ),
                      Text(
                        "3.2 MB • 24 Pages",
                        style: TextStyle(
                          fontSize: 12,
                          color: kTextLight,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.download_outlined,
                    color: kTextDark,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Downloading file...")),
                    );
                    print("Downloading file...");
                  },
                ),
              ],
            ),
          ),
          _buildPostInteractions(index),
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
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: kTextDark,
            ),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              "https://picsum.photos/600/400?random=$index",
              fit: BoxFit.cover,
              width: double.infinity,
              height: 200,
            ),
          ),
          _buildPostInteractions(index),
        ],
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const UploadPage()),
        );
      },
      backgroundColor: kSoftBlack,
      elevation: 8,
      child: Icon(Icons.add, color: kCardBgColor, size: 30),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      color: kCardBgColor,
      elevation: 10,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          _buildNavItem(Icons.home_outlined, 0, 'Home', () {
            setState(() => _bottomNavIndex = 0);
          }),
          _buildNavItem(Icons.search, 1, 'Search', () {
            setState(() => _bottomNavIndex = 1);
          }),
          const SizedBox(width: 48),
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

  Widget _buildNavItem(
    IconData icon,
    int index,
    String label,
    VoidCallback onPressed,
  ) {
    return IconButton(
      icon: Icon(
        icon,
        color: _bottomNavIndex == index ? kSoftBlack : kTextLight,
        size: 28,
      ),
      onPressed: onPressed,
      tooltip: label,
    );
  }

  void _handleLike(int postIndex, bool isLiked) {
    if (isLiked) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Post $postIndex Liked!")));
      print("Post $postIndex liked!");
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Post $postIndex Unliked!")));
      print("Post $postIndex unliked!");
    }
  }

  void _sharePost(String text, String url) {
    Share.share('$text\n$url');
  }

  void _showMoreOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: kCardBgColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.edit, color: kTextDark),
                title: Text("Edit", style: TextStyle(color: kTextDark)),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Edit functionality")),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.delete, color: kErrorRed),
                title: Text("Delete", style: TextStyle(color: kErrorRed)),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Post deleted")));
                },
              ),
              ListTile(
                leading: Icon(Icons.close, color: kTextLight),
                title: Text("Cancel", style: TextStyle(color: kTextLight)),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      },
    );
  }

  // 🆕 الدالة المعدلة للكومنتات مع اللايكات
  void _showCommentsBottomSheet(BuildContext context) {
    // 🆕 قائمة أسماء المستخدمين الوهمية
    List<String> userNames = [
      "Ahmed Mohamed",
      "Sara Ali",
      "Omar Hassan",
      "Nour Emad",
      "Youssef Mahmoud",
      "Fatma Ibrahim",
      "Mahmoud Khalil",
      "Aya Mostafa",
      "Karim Samy",
      "Lina Ashraf"
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setStateInner) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.7,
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
                        color: kTextLight.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Comments (${_comments.length})",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: kTextDark,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _comments.length,
                        itemBuilder: (context, index) {
                          bool isCommentLiked = _isCommentLiked[index] ?? false;
                          int likesCount = _commentLikesCount[index] ?? 0;
                          String userName = userNames[index % userNames.length];

                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: kOffWhite,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  radius: 18,
                                  backgroundImage: NetworkImage(
                                    "https://i.pravatar.cc/150?img=${index + 1}",
                                  ),
                                  backgroundColor: kMintGreen.withOpacity(0.7),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            userName,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                              color: kTextDark,
                                            ),
                                          ),
                                          Text(
                                            "${index + 1}h ago",
                                            style: TextStyle(
                                              fontSize: 10,
                                              color: kTextLight,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        _comments[index],
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: kTextDark,
                                          height: 1.4,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              setStateInner(() {
                                                _isCommentLiked[index] = !isCommentLiked;
                                                if (_isCommentLiked[index]!) {
                                                  _commentLikesCount[index] = likesCount + 1;
                                                } else {
                                                  _commentLikesCount[index] = likesCount - 1;
                                                }
                                              });
                                            },
                                            child: Row(
                                              children: [
                                                Icon(
                                                  isCommentLiked ? Icons.favorite : Icons.favorite_border,
                                                  size: 16,
                                                  color: isCommentLiked ? kErrorRed : kTextLight,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  '${_commentLikesCount[index] ?? 0}',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: isCommentLiked ? kErrorRed : kTextLight,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          GestureDetector(
                                            onTap: () {
                                              // رد على الكومنت
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(content: Text("Reply to $userName")),
                                              );
                                            },
                                            child: Row(
                                              children: [
                                                Icon(
                                                  Icons.reply,
                                                  size: 16,
                                                  color: kTextLight,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  'Reply',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: kTextLight,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    Divider(color: kTextLight.withOpacity(0.2)),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _commentController,
                            decoration: InputDecoration(
                              hintText: "Add a comment...",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25),
                                borderSide: BorderSide.none,
                              ),
                              fillColor: kMintGreen.withOpacity(0.1),
                              filled: true,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                            ),
                            onSubmitted: (value) {
                              if (value.isNotEmpty) {
                                setStateInner(() {
                                  _comments.add(value);
                                  _isCommentLiked[_comments.length - 1] = false;
                                  _commentLikesCount[_comments.length - 1] = 0;
                                  _commentController.clear();
                                });
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Comment sent!"),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: Icon(
                            Icons.send,
                            color: kTextDark,
                          ),
                          onPressed: () {
                            if (_commentController.text.isNotEmpty) {
                              setStateInner(() {
                                _comments.add(_commentController.text);
                                _isCommentLiked[_comments.length - 1] = false;
                                _commentLikesCount[_comments.length - 1] = 0;
                                _commentController.clear();
                              });
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Comment sent!")),
                              );
                            }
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
      },
    );
    print("Comments button tapped!");
  }

  void _handleReport(String reason) {
    print("Post reported for reason: $reason");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Post reported: $reason"),
        backgroundColor: kSuccessGreen,
      ),
    );
  }

  void _showReportBottomSheet(BuildContext context) {
    TextEditingController otherReasonController = TextEditingController();
    String? selectedReason;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setStateInner) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: kBackgroundColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 40,
                        height: 5,
                        decoration: BoxDecoration(
                          color: kTextLight.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "Report Post",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: kTextDark,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "Please select a reason for reporting this post:",
                        style: TextStyle(
                          color: kTextDark,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Column(
                        children: [
                          _buildReportOption(
                            "Inappropriate content",
                            selectedReason,
                            setStateInner,
                            (value) => selectedReason = value,
                          ),
                          _buildReportOption(
                            "Spam or misleading",
                            selectedReason,
                            setStateInner,
                            (value) => selectedReason = value,
                          ),
                          _buildReportOption(
                            "Hate speech or harassment",
                            selectedReason,
                            setStateInner,
                            (value) => selectedReason = value,
                          ),
                          _buildReportOption(
                            "Intellectual property infringement",
                            selectedReason,
                            setStateInner,
                            (value) => selectedReason = value,
                          ),
                          _buildReportOption(
                            "Other (please specify)",
                            selectedReason,
                            setStateInner,
                            (value) => selectedReason = value,
                          ),
                        ],
                      ),
                      if (selectedReason == "Other (please specify)")
                        Padding(
                          padding: const EdgeInsets.only(top: 10.0),
                          child: TextField(
                            controller: otherReasonController,
                            decoration: InputDecoration(
                              hintText: "Enter your reason...",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: kTextLight.withOpacity(0.5),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: kMintGreen,
                                ),
                              ),
                            ),
                            maxLines: 3,
                          ),
                        ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          if (selectedReason != null) {
                            String finalReason = selectedReason!;
                            if (selectedReason == "Other (please specify)" &&
                                otherReasonController.text.isNotEmpty) {
                              finalReason = "Other: ${otherReasonController.text}";
                              _handleReport(finalReason);
                              Navigator.pop(context);
                            } else if (selectedReason == "Other (please specify)" &&
                                otherReasonController.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Please describe your reason."),
                                  backgroundColor: kErrorRed,
                                ),
                              );
                            } else {
                              _handleReport(finalReason);
                              Navigator.pop(context);
                            }
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Please select a reason."),
                                backgroundColor: kErrorRed,
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kErrorRed,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          "Submit Report",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: kCardBgColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildReportOption(
    String title,
    String? selectedReason,
    StateSetter setStateInner,
    Function(String) onSelect,
  ) {
    return RadioListTile<String>(
      title: Text(
        title,
        style: TextStyle(
          color: kTextDark,
          fontWeight: selectedReason == title ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      value: title,
      groupValue: selectedReason,
      onChanged: (String? value) {
        setStateInner(() {
          onSelect(value!);
        });
      },
      activeColor: kErrorRed,
      tileColor: kBackgroundColor,
      contentPadding: EdgeInsets.zero,
      dense: true,
    );
  }
}