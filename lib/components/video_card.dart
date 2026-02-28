import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:video_player/video_player.dart';

class VideoCard extends StatefulWidget {
  final String? videoId;
  final String title;
  final String? assetPath;
  final String? networkUrl;

  const VideoCard({
    super.key,
    this.videoId,
    required this.title,
    this.assetPath,
    this.networkUrl,
  });

  @override
  State<VideoCard> createState() => _VideoCardState();
}

class _VideoCardState extends State<VideoCard> {
  YoutubePlayerController? _youtubeController;
  VideoPlayerController? _assetController;
  bool _showPlayer = false;

  @override
  void initState() {
    super.initState();
    if (widget.videoId != null) {
      _youtubeController = YoutubePlayerController(
        initialVideoId: widget.videoId!,
        flags: const YoutubePlayerFlags(
          autoPlay: false,
          mute: false,
          disableDragSeek: true,
        ),
      );
    } else if (widget.assetPath != null) {
      _assetController = VideoPlayerController.asset(widget.assetPath!)
        ..initialize().then((_) {
          if (mounted) setState(() {});
        });
    } else if (widget.networkUrl != null) {
      _assetController = VideoPlayerController.networkUrl(Uri.parse(widget.networkUrl!))
        ..initialize().then((_) {
          if (mounted) setState(() {});
        });
    }
  }

  @override
  void dispose() {
    _youtubeController?.dispose();
    _assetController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: _showPlayer
                  ? _buildPlayer()
                  : _buildPlaceholder(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              widget.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayer() {
    if (_youtubeController != null) {
      return YoutubePlayer(
        controller: _youtubeController!,
        showVideoProgressIndicator: true,
        progressIndicatorColor: Colors.red,
      );
    } else if (_assetController != null && _assetController!.value.isInitialized) {
      return Stack(
        alignment: Alignment.bottomCenter,
        children: [
          VideoPlayer(_assetController!),
          VideoProgressIndicator(_assetController!, allowScrubbing: true),
          Center(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _assetController!.value.isPlaying
                      ? _assetController!.pause()
                      : _assetController!.play();
                });
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _assetController!.value.isPlaying ? Icons.pause : Icons.play_arrow,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            ),
          ),
        ],
      );
    }
    return const Center(child: CircularProgressIndicator(color: Colors.red));
  }

  Widget _buildPlaceholder() {
    return Stack(
      alignment: Alignment.center,
      children: [
        if (widget.videoId != null)
          Image.network(
            'https://img.youtube.com/vi/${widget.videoId}/0.jpg',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: Colors.grey[200],
              child: const Icon(Icons.broken_image, color: Colors.grey),
            ),
          )
        else
          Container(
            color: Colors.grey[300],
            width: double.infinity,
            height: double.infinity,
            child: const Icon(Icons.video_library, size: 50, color: Colors.grey),
          ),
        GestureDetector(
          onTap: () {
            setState(() => _showPlayer = true);
            if (_assetController != null) _assetController!.play();
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.play_arrow, color: Colors.white, size: 32),
          ),
        ),
      ],
    );
  }
}
