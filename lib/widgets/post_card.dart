import 'package:flutter/material.dart';
import '../models/travel_post.dart';
import 'video_post_widget.dart';

class PostCard extends StatelessWidget {
  final TravelPost post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20), // Rounded corners para sa card
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- HEADER SECTION ---
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [Colors.orange, Colors.pink]),
                  ),
                  child: CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(post.profilePic),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.username,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 12, color: Colors.redAccent),
                          const SizedBox(width: 4),
                          Text(
                            post.location,
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
              ],
            ),
          ),

          // --- MEDIA SECTION (IMAGE/VIDEO) ---
          ClipRRect(
            borderRadius: BorderRadius.circular(0), // Pwede ring lagyan ng radius kung gusto mo
            child: post.videoUrl != null && post.videoUrl!.isNotEmpty
                ? VideoPostWidget(videoPath: post.videoUrl!)
                : Image.network(
              post.mainImage,
              width: double.infinity,
              height: 350,
              fit: BoxFit.cover,
            ),
          ),

          // --- ACTION BAR ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _buildActionButton(Icons.favorite_border, Colors.black),
                    _buildActionButton(Icons.chat_bubble_outline, Colors.black),
                    _buildActionButton(Icons.send_rounded, Colors.black),
                  ],
                ),
                _buildActionButton(Icons.bookmark_border, Colors.black),
              ],
            ),
          ),

          // --- DESCRIPTION SECTION ---
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${post.likes} likes",
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 6),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: Colors.black87, fontSize: 14, height: 1.4),
                    children: [
                      TextSpan(
                        text: "${post.username} ",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: post.description),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper para sa Action Buttons
  Widget _buildActionButton(IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(right: 15),
      child: Icon(icon, color: color, size: 26),
    );
  }
}