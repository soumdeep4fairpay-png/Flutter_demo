import 'package:flutter/material.dart';
import '../components/sidebar.dart';
import '../components/image_components/image_gallery_item.dart';
import 'image_viewer_page.dart';

class ImagePage extends StatelessWidget {
  const ImagePage({super.key});

  final List<Map<String, String>> galleryItems = const [
    {
      "url": "https://images.unsplash.com/photo-1575936123452-b67c3203c357?auto=format&fit=crop&q=80&w=800",
      "title": "Global Summit: Leaders gather for climate action"
    },
    {
      "url": "https://images.unsplash.com/photo-1526628953301-3e589a6a8b74?auto=format&fit=crop&q=80&w=800",
      "title": "Stock markets hit record highs amid economic optimism"
    },
    {
      "url": "https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&q=80&w=800",
      "title": "Modern infrastructure projects shaping the future city"
    },
    {
      "url": "https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&q=80&w=800",
      "title": "Digital transformation: The rise of workspace technology"
    },
    {
      "url": "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&q=80&w=800",
      "title": "The evolution of modern architecture and design"
    },
    {
      "url": "https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&q=80&w=800",
      "title": "Collaborative tech teams driving global innovation"
    },
    {
      "url": "https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&q=80&w=800",
      "title": "Exploring the boundaries of space and deep sea"
    },
    {
      "url": "https://images.unsplash.com/photo-1507413245164-6160d8298b31?auto=format&fit=crop&q=80&w=800",
      "title": "Advancements in medical research and biotechnology"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "GALLERY",
          style: TextStyle(
            color: Color(0xFF1A1A1A),
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.grid_view, color: Colors.black87),
            onPressed: () {},
          ),
        ],
        centerTitle: true,
      ),
      drawer: const Sidebar(currentRoute: '/images'),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 20),
              child: Text(
                "Visual stories from around the world. Captured by our award-winning photojournalists.",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  height: 1.5,
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.8,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = galleryItems[index];
                  return ImageGalleryItem(
                    imageUrl: item['url']!,
                    title: item['title'],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ImageViewerPage(
                          imageUrl: item['url']!,
                          title: item['title'],
                        ),
                      ),
                    ),
                  );
                },
                childCount: galleryItems.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}
