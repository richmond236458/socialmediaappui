import 'package:flutter/material.dart';
import '../models/travel_post.dart';
import '../widgets/post_card.dart';
import '../widgets/create_post_screen.dart';

class FeedScreen extends StatelessWidget {
  FeedScreen({super.key});

  final List<TravelPost> travelData = [
    TravelPost(
      username: "Wanderlust_Diaries",
      profilePic: "https://i.pravatar.cc/150?img=10",
      location: "Santorini, Greece",
      description: "Sunsets in Oia are just magical. 🌅 #Travel",
      mainImage: "https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?w=800",
      likes: "14,250",
      videoUrl: null,
    ),
    TravelPost(
      username: "ZenTraveler",
      profilePic: "https://i.pravatar.cc/150?img=44",
      location: "Arashiyama, Kyoto",
      description: "Lost in the bamboo forest. The sound of the wind here is so peaceful. 🎋⛩️",
      mainImage: "https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?w=800",
      likes: "12,850",
      videoUrl: null, // Image
    ),
    TravelPost(
    username: "Island_Hopper",
    profilePic: "https://i.pravatar.cc/150?img=5",
    location: "Maldives",
    description: "Walking on sunshine! 🌴",
    mainImage: "https://images.unsplash.com/photo-1514282401047-d79a71a590e8?w=800", // Dapat valid image URL ito
    likes: "25,000",
    videoUrl: "https://media.istockphoto.com/id/1487778807/video/aerial-view-of-woman-walking-on-incredible-maldivian-beach.mp4?s=mp4-640x640-is&k=20&c=sWwIFYkOsTIV5xFL6fGhOcONr0tm0l4H9deVJHg9xf8=",
    ),
    TravelPost(
      username: "Global_Explorer",
      profilePic: "https://i.pravatar.cc/150?img=12",
      location: "Kyoto, Japan",
      description: "Peaceful morning at the bamboo forest. 🎋",
      mainImage: "https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?w=800",
      likes: "8,902",
      videoUrl: null,
    ),
    TravelPost(
      username: "Island_explorer",
      profilePic: "https://i.pravatar.cc/150?img=32",
      location: "Maldives",
      description: "Paradise Island, Enjoy the relaxing view in the dream",
      mainImage: "https://images.unsplash.com/photo-1514282401047-d79a71a590e8?w=800",
      likes: "100,000",
      videoUrl: "https://media.istockphoto.com/id/1290943171/video/aerial-view-of-nice-day-young-couple-in-love-kayaking-on-sea-together-on-a-tropical-climate.mp4?s=mp4-640x640-is&k=20&c=m42IYhM7EFyxO20RsW1ty4QaJBS3nLxtAl_LF1jeW4M=",
    ),
    TravelPost(
      username: "Aurora_Hunter",
      profilePic: "https://i.pravatar.cc/150?img=68",
      location: "Reykjavík, Iceland",
      description: "Finally caught the Northern Lights! No words can describe this magic. 🌌💚 #Aurora #Iceland",
      mainImage: "https://images.unsplash.com/photo-1483347756197-71ef80e95f73?w=800",
      likes: "98,100",
      videoUrl: null,
    ),
    TravelPost(
      username: "City_Slicker",
      profilePic: "https://i.pravatar.cc/150?img=52",
      location: "Times Square, NYC",
      description: "The city that never sleeps. The energy here is unmatched! 🍎🗽 #NYC #CityVibes",
      mainImage: "https://images.unsplash.com/photo-1485871981521-5b1fd3805eee?w=800",
      likes: "31,450",
      videoUrl: null,
    ),
    TravelPost(
      username: "Ocean_Drifter",
      profilePic: "https://i.pravatar.cc/150?img=20",
      location: "Bali, Indonesia",
      description: "Golden hour in Bali is something else. 🌅🌊 #Bali #Sunset",
      mainImage: "https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=800",
      likes: "19,000",
      videoUrl: "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4", // Butterfly sample video
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
            "Beautiful Places",
            style: TextStyle(
                fontFamily: 'Georgia',
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2
            )
        ),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_none), onPressed: () {}),
        ],
      ),
      body: ListView(
        children: [
          const CreatePostBar(),

          // --- NEW: STORIES SECTION ---
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Text("Explore Wonders", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          SizedBox(
            height: 110,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: travelData.length,
              padding: const EdgeInsets.only(left: 12),
              itemBuilder: (context, index) {
                return _buildStoryAvatar(travelData[index]);
              },
            ),
          ),

          const Divider(height: 30),

          // --- FEED SECTION ---
          ...travelData.map((post) => PostCard(post: post)).toList(),
        ],
      ),
      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add_location_alt_outlined),
      ),
    );
  }

  // Widget para sa bilog na stories
  Widget _buildStoryAvatar(TravelPost post) {
    return Padding(
      padding: const EdgeInsets.only(right: 15),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(colors: [Colors.blue, Colors.green]),
            ),
            child: CircleAvatar(
              radius: 35,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 32,
                backgroundImage: NetworkImage(post.mainImage), // Image ng place ang lilitaw
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(post.location.split(',')[0], style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}