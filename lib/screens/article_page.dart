import 'package:flutter/material.dart';
import '../components/section_title.dart';
import '../components/video_card.dart';
import '../components/category_chip.dart';
import '../components/sidebar.dart';
import '../components/footer.dart';
import '../components/news_components/news_hero.dart';
import '../components/news_components/trending_bar.dart';
import '../components/news_components/news_list_item.dart';
import 'news_detail_page.dart';
import 'video_page.dart';

class ArticlePage extends StatefulWidget {
  const ArticlePage({super.key});

  @override
  State<ArticlePage> createState() => _ArticlePageState();
}

class _ArticlePageState extends State<ArticlePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  void _navigateToDetail(String headline, String imageUrl, {String? subText, String? time}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NewsDetailPage(
          headline: headline,
          imageUrl: imageUrl,
          subText: subText,
          time: time,
        ),
      ),
    );
  }

  void _navigateToVideos() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const VideoPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      drawer: const Sidebar(currentRoute: '/'),
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCategorySection(),
            const TrendingBar(topics: ["UnionBudget2024", "Olympics2024", "AIRevolution", "ClimateAction"]),
            const SizedBox(height: 16),
            
            // Hero Section
            NewsHero(
              category: "POLITICS",
              headline: "PM arrives for the international trade summit, expected to sign major deals",
              imageUrl: "https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&q=80&w=800",
              time: "12 mins ago",
              onTap: () => _navigateToDetail(
                "PM arrives for the international trade summit, expected to sign major deals",
                "https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&q=80&w=800",
                time: "12 mins ago",
              ),
            ),

            const Padding(
              padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: SectionTitle(title: "In Focus"),
            ),
            
            // Focus List
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  NewsListItem(
                    category: "Environment",
                    headline: "Global Summit: Leaders gather to discuss climate action and sustainability",
                    imageUrl: "https://images.unsplash.com/photo-1575936123452-b67c3203c357?auto=format&fit=crop&q=80&w=400",
                    time: "1 hour ago",
                    onTap: () => _navigateToDetail(
                      "Global Summit: Leaders gather to discuss climate action and sustainability",
                      "https://images.unsplash.com/photo-1575936123452-b67c3203c357?auto=format&fit=crop&q=80&w=400",
                    ),
                  ),
                  NewsListItem(
                    category: "Economy",
                    headline: "Markets reach all-time high amid positive economic indicators",
                    imageUrl: "https://images.unsplash.com/photo-1526628953301-3e589a6a8b74?auto=format&fit=crop&q=80&w=400",
                    time: "2 hours ago",
                    onTap: () => _navigateToDetail(
                      "Markets reach all-time high amid positive economic indicators",
                      "https://images.unsplash.com/photo-1526628953301-3e589a6a8b74?auto=format&fit=crop&q=80&w=400",
                    ),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.fromLTRB(16, 24, 16, 12),
              child: SectionTitle(title: "Videos"),
            ),

            _buildVideoSection(),

            const Padding(
              padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: SectionTitle(title: "Latest News"),
            ),

            // Latest News Feed
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  NewsListItem(
                    headline: "SpaceX successfully launches new communication satellites",
                    imageUrl: "https://images.unsplash.com/photo-1517976487492-5750f3195933?auto=format&fit=crop&q=80&w=800",
                    time: "10 mins ago",
                    onTap: () => _navigateToDetail(
                      "SpaceX successfully launches new communication satellites",
                      "https://images.unsplash.com/photo-1517976487492-5750f3195933?auto=format&fit=crop&q=80&w=800",
                      time: "10 mins ago",
                    ),
                  ),
                  NewsListItem(
                    headline: "New archaeological discovery in Egypt reveals hidden tomb",
                    imageUrl: "https://images.unsplash.com/photo-1503177119275-0aa32b3a9368?auto=format&fit=crop&q=80&w=800",
                    time: "25 mins ago",
                    onTap: () => _navigateToDetail(
                      "New archaeological discovery in Egypt reveals hidden tomb",
                      "https://images.unsplash.com/photo-1503177119275-0aa32b3a9368?auto=format&fit=crop&q=80&w=800",
                      time: "25 mins ago",
                    ),
                  ),
                  NewsListItem(
                    headline: "Major breakthrough in renewable energy storage technology",
                    imageUrl: "https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?auto=format&fit=crop&q=80&w=800",
                    time: "45 mins ago",
                    onTap: () => _navigateToDetail(
                      "Major breakthrough in renewable energy storage technology",
                      "https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?auto=format&fit=crop&q=80&w=800",
                      time: "45 mins ago",
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            const Footer(),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: _isSearching
          ? TextField(
              controller: _searchController,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: "Search news...",
                border: InputBorder.none,
              ),
              style: const TextStyle(fontSize: 18),
              onSubmitted: (value) {
                setState(() => _isSearching = false);
              },
            )
          : const Text(
              "THE HINDU",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
                letterSpacing: 1.2,
                fontFamily: 'Serif',
              ),
            ),
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: Colors.black),
        onPressed: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      actions: [
        IconButton(
          icon: Icon(_isSearching ? Icons.close : Icons.search, color: Colors.black),
          onPressed: () {
            setState(() {
              _isSearching = !_isSearching;
              if (!_isSearching) _searchController.clear();
            });
          },
        ),
        if (!_isSearching) _buildSubscribeButton(),
      ],
    );
  }

  Widget _buildSubscribeButton() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFB71C1C),
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Center(
          child: Text(
            "SUBSCRIBE",
            style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget _buildCategorySection() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: const [
          CategoryChip(label: "All", isSelected: true),
          CategoryChip(label: "National"),
          CategoryChip(label: "International"),
          CategoryChip(label: "Business"),
          CategoryChip(label: "Sport"),
          CategoryChip(label: "Sci-Tech"),
        ],
      ),
    );
  }

  Widget _buildVideoSection() {
    return SizedBox(
      height: 250, // Increased height to accommodate the new VideoCard layout
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 16),
        children: [
          SizedBox(
            width: 300,
            child: GestureDetector(
              onTap: _navigateToVideos,
              child: const VideoCard(
                videoId: "XlzV7j9CRiY",
                title: "Union Budget 2024: Key Highlights",
              ),
            ),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: 300,
            child: GestureDetector(
              onTap: _navigateToVideos,
              child: const VideoCard(
                videoId: "PNdu5pXGSDw",
                title: "AI in Modern Journalism",
              ),
            ),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: 300,
            child: GestureDetector(
              onTap: _navigateToVideos,
              child: const VideoCard(
                videoId: "C48xmS9lho0",
                title: "Inside the Space Station",
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
    );
  }
}
