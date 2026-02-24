import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CreatePostBar extends StatefulWidget {
  const CreatePostBar({super.key});

  @override
  State<CreatePostBar> createState() => _CreatePostBarState();
}

class _CreatePostBarState extends State<CreatePostBar> {
  File? _selectedImage;
  File? _selectedVideo; // New variable para sa video

  final ImagePicker _picker = ImagePicker();

  // Function para kumuha ng Image
  Future<void> _pickImage(ImageSource source) async {
    final XFile? image = await _picker.pickImage(source: source);
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
        _selectedVideo = null; // Siguraduhin na isa lang ang laman
      });
    }
    if (mounted) Navigator.pop(context);
  }

  // Function para kumuha ng Video
  Future<void> _pickVideo(ImageSource source) async {
    final XFile? video = await _picker.pickVideo(source: source);
    if (video != null) {
      setState(() {
        _selectedVideo = File(video.path);
        _selectedImage = null; // Siguraduhin na isa lang ang laman
      });
    }
    if (mounted) Navigator.pop(context);
  }

  // Updated Menu para sa Upload
  void _showUploadMenu({required bool isVideo}) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Text(isVideo ? "Upload Video" : "Upload Photo",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library, color: Colors.green),
                title: const Text("Gallery"),
                onTap: () => isVideo ? _pickVideo(ImageSource.gallery) : _pickImage(ImageSource.gallery),
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Colors.blue),
                title: const Text("Camera"),
                onTap: () => isVideo ? _pickVideo(ImageSource.camera) : _pickImage(ImageSource.camera),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.white,
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=3'),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "What's on your mind?",
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),

          // --- PREVIEW SECTION (IMAGE OR VIDEO) ---
          if (_selectedImage != null) _buildPreview(isImage: true),
          if (_selectedVideo != null) _buildPreview(isImage: false),

          const Divider(height: 25),

          // Post Options
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _postOption(Icons.videocam, Colors.red, "Video", () => _showUploadMenu(isVideo: true)),
              _postOption(Icons.photo_library, Colors.green, "Photo", () => _showUploadMenu(isVideo: false)),
              _postOption(Icons.location_on, Colors.orange, "Check-in", () {}),
            ],
          ),
        ],
      ),
    );
  }

  // Reusable Preview Widget
  Widget _buildPreview({required bool isImage}) {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.black12,
            borderRadius: BorderRadius.circular(10),
          ),
          child: isImage
              ? ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.file(_selectedImage!, fit: BoxFit.cover),
          )
              : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.video_file, size: 50, color: Colors.blue),
              Text(_selectedVideo!.path.split('/').last, style: const TextStyle(fontSize: 12)),
              const Text("Video ready for upload", style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        Positioned(
          right: 5,
          top: 15,
          child: GestureDetector(
            onTap: () => setState(() {
              _selectedImage = null;
              _selectedVideo = null;
            }),
            child: const CircleAvatar(
              backgroundColor: Colors.black54,
              radius: 15,
              child: Icon(Icons.close, color: Colors.white, size: 18),
            ),
          ),
        ),
      ],
    );
  }

  Widget _postOption(IconData icon, Color color, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 5),
          Text(label),
        ],
      ),
    );
  }
}