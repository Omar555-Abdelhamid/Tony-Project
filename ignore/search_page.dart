// lib/search_page.dart
import 'package:flutter/material.dart';

// --- 🎨 Color Palette (يمكنك استيرادها من ملف الألوان الرئيسي إذا كان موجوداً) ---
final Color kPrimaryColor = const Color(0xFF1E1E1E);
final Color kSecondaryColor = const Color(0xFF5F5F5F);
final Color kAccentColor = const Color(0xFFD6EADF);
final Color kCardBgColor = const Color(0xFFFFFFFF);
final Color kBackgroundColor = const Color(0xFFF8F9FA);

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  List<String> _searchResults = []; // نتائج البحث الوهمية
  final List<String> _recentSearches = [
    "Physics Ch.5",
    "Calculus Notes",
    "Data Structures Algorithms",
    "AI Lectures",
  ]; // عمليات البحث الأخيرة الوهمية

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _searchResults = [];
      });
      return;
    }
    // هنا يمكن استدعاء API أو البحث في قاعدة البيانات المحلية
    // هذا مثال وهمي لنتائج البحث
    setState(() {
      _searchResults =
          [
                "Result for '$query' 1",
                "Result for '$query' 2",
                "Result for '$query' 3",
                "Another result for '$query' in a different category",
              ]
              .where(
                (result) => result.toLowerCase().contains(query.toLowerCase()),
              )
              .toList();

      // إضافة البحث الحالي إلى قائمة عمليات البحث الأخيرة (مع تجنب التكرار والحد الأقصى)
      if (!_recentSearches.contains(query)) {
        _recentSearches.insert(0, query); // إضافة إلى البداية
        if (_recentSearches.length > 5) {
          _recentSearches.removeLast(); // الحفاظ على آخر 5 عمليات بحث
        }
      }
    });
  }

  void _clearRecentSearches() {
    setState(() {
      _recentSearches.clear();
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Recent searches cleared")));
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
          "Search",
          style: TextStyle(
            color: kPrimaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // شريط البحث
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onSubmitted: _performSearch, // عند الضغط على Enter
              onChanged: (value) {
                // يمكنك تفعيل البحث الفوري هنا إذا أردت
                // _performSearch(value);
              },
              decoration: InputDecoration(
                hintText: "Search for materials, folders...",
                prefixIcon: Icon(Icons.search, color: kSecondaryColor),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.clear, color: kSecondaryColor),
                        onPressed: () {
                          _searchController.clear();
                          _performSearch(''); // مسح نتائج البحث أيضًا
                        },
                      )
                    : null,
                filled: true,
                fillColor: kCardBgColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: kPrimaryColor, width: 1.5),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 15,
                  horizontal: 20,
                ),
              ),
            ),
          ),
          Expanded(
            child: _searchResults.isNotEmpty
                ? _buildSearchResults()
                : _buildRecentSearches(), // عرض النتائج أو عمليات البحث الأخيرة
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    return ListView.builder(
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        return Card(
          color: kCardBgColor,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: Icon(Icons.folder_open_outlined, color: kPrimaryColor),
            title: Text(
              _searchResults[index],
              style: TextStyle(color: kPrimaryColor),
            ),
            subtitle: Text(
              "Description of the search result",
              style: TextStyle(color: kSecondaryColor),
            ),
            trailing: Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: kSecondaryColor,
            ),
            onTap: () {
              // TODO: افتح صفحة التفاصيل للمادة/المجلد
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Tapped on ${_searchResults[index]}")),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildRecentSearches() {
    if (_recentSearches.isEmpty) {
      return Center(
        child: Text(
          "Start searching to see recent queries!",
          style: TextStyle(color: kSecondaryColor),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Recent Searches",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryColor,
                ),
              ),
              TextButton(
                onPressed: _clearRecentSearches,
                child: Text(
                  "Clear All",
                  style: TextStyle(color: Colors.redAccent, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _recentSearches.length,
            itemBuilder: (context, index) {
              final search = _recentSearches[index];
              return Card(
                color: kCardBgColor,
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                elevation: 0.5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListTile(
                  leading: Icon(Icons.history, color: kSecondaryColor),
                  title: Text(search, style: TextStyle(color: kPrimaryColor)),
                  trailing: Icon(
                    Icons.north_west,
                    size: 16,
                    color: kSecondaryColor,
                  ), // أيقونة لإعادة البحث
                  onTap: () {
                    _searchController.text = search;
                    _performSearch(search);
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
