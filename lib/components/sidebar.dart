import 'package:flutter/material.dart';
import '../screens/video_page.dart';
import '../screens/image_page.dart';
import '../screens/article_page.dart';
import 'sidebar/sidebar_header.dart';
import 'sidebar/sidebar_menu_item.dart';

class Sidebar extends StatelessWidget {
  final String currentRoute;
  const Sidebar({super.key, this.currentRoute = '/'});

  void _navigateTo(BuildContext context, Widget destination, String routeName) {
    Navigator.pop(context); // Close drawer
    if (currentRoute == routeName) return; // Already on this page
    
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        settings: RouteSettings(name: routeName),
        builder: (context) => destination,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      child: Column(
        children: [
          const SidebarHeader(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                SidebarMenuItem(
                  icon: Icons.home_outlined,
                  title: "Home",
                  isSelected: currentRoute == '/',
                  onTap: () => _navigateTo(context, const ArticlePage(), '/'),
                ),
                SidebarMenuItem(
                  icon: Icons.video_library_outlined,
                  title: "Videos",
                  isSelected: currentRoute == '/videos',
                  onTap: () => _navigateTo(context, const VideoPage(), '/videos'),
                ),
                SidebarMenuItem(
                  icon: Icons.image_outlined,
                  title: "Images",
                  isSelected: currentRoute == '/images',
                  onTap: () => _navigateTo(context, const ImagePage(), '/images'),
                ),
                SidebarMenuItem(
                  icon: Icons.newspaper_outlined,
                  title: "Today's Paper",
                  trailingText: "NEW",
                  onTap: () {},
                ),
                SidebarMenuItem(
                  icon: Icons.trending_up_outlined,
                  title: "Trending",
                  onTap: () {},
                ),
                
                const Padding(
                  padding: EdgeInsets.fromLTRB(24, 20, 24, 8),
                  child: Text(
                    "SECTIONS",
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                
                SidebarMenuItem(icon: Icons.public_outlined, title: "World", onTap: () {}),
                SidebarMenuItem(icon: Icons.flag_outlined, title: "National", onTap: () {}),
                SidebarMenuItem(icon: Icons.business_center_outlined, title: "Business", onTap: () {}),
                SidebarMenuItem(icon: Icons.sports_soccer_outlined, title: "Sport", onTap: () {}),
                SidebarMenuItem(icon: Icons.science_outlined, title: "Sci-Tech", onTap: () {}),
                
                const Divider(height: 32, indent: 20, endIndent: 20),
                
                SidebarMenuItem(icon: Icons.bookmark_outline, title: "Bookmarks", onTap: () {}),
                SidebarMenuItem(icon: Icons.settings_outlined, title: "Settings", onTap: () {}),
              ],
            ),
          ),
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey[100]!)),
      ),
      child: Column(
        children: [
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB71C1C),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 48),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "SUBSCRIBE NOW",
              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "App Version 2.4.0",
            style: TextStyle(color: Colors.grey[400], fontSize: 10, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
