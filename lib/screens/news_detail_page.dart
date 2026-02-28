import 'package:flutter/material.dart';
import '../components/news_components/news_author_bar.dart';

class NewsDetailPage extends StatelessWidget {
  final String headline;
  final String? subText;
  final String imageUrl;
  final String? time;

  const NewsDetailPage({
    super.key,
    required this.headline,
    this.subText,
    required this.imageUrl,
    this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (time != null) _buildCategoryTag(),
                  const SizedBox(height: 12),
                  Text(
                    headline,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      height: 1.25,
                      color: Color(0xFF1A1A1A),
                      fontFamily: 'Serif',
                    ),
                  ),
                  if (subText != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      subText!,
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey[800],
                        height: 1.5,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  const NewsAuthorBar(
                    authorName: "Soumya Ranjan",
                    publishDate: "August 24, 2024",
                    readTime: "5 min read",
                  ),
                  const SizedBox(height: 24),
                  _buildArticleContent(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      backgroundColor: Colors.white,
      elevation: 0,
      leading: CircleAvatar(
        backgroundColor: Colors.white.withValues(alpha: 0.8),
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          tag: imageUrl,
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: Colors.grey[200],
              child: const Icon(Icons.image, size: 50, color: Colors.grey),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryTag() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.red[50],
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        time!.toUpperCase(),
        style: TextStyle(
          color: Colors.red[900],
          fontWeight: FontWeight.bold,
          fontSize: 10,
          letterSpacing: 1.1,
        ),
      ),
    );
  }

  Widget _buildArticleContent() {
    return const Text(
      "The international trade summit commenced today with a focus on strengthening economic ties and addressing global supply chain challenges. Leaders from over 50 nations have gathered to deliberate on policies that promote sustainable growth and digital transformation in emerging markets.\n\nSpeaking at the opening ceremony, the Prime Minister emphasized the importance of multilateral cooperation. \"In an increasingly interconnected world, our collective progress depends on our ability to work together towards shared goals,\" he stated. \n\nKey discussion points include the reduction of trade barriers, investments in green energy infrastructure, and the development of robust frameworks for international data privacy. Analysts expect several major bilateral agreements to be signed by the end of the week, potentially reshaping trade dynamics in the Southeast Asian region.\n\nFurthermore, the summit is providing a platform for small and medium-sized enterprises to showcase their innovations and connect with global investors. The commitment to inclusive growth remains at the forefront of the agenda, with special sessions dedicated to empowering local economies through technology and education.",
      style: TextStyle(
        fontSize: 18,
        color: Color(0xFF2C2C2C),
        height: 1.7,
      ),
    );
  }
}
