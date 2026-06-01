import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ReceivedPhotosSection extends StatefulWidget {
  const ReceivedPhotosSection({super.key});

  @override
  State<ReceivedPhotosSection> createState() => _ReceivedPhotosSectionState();
}

class _ReceivedPhotosSectionState extends State<ReceivedPhotosSection> {
  final ImagePicker _picker = ImagePicker();
  final List<File> _images = [];

  // 📸 Camera
  Future<void> _pickFromCamera() async {
    if (_images.length >= 5) return;

    final picked = await _picker.pickImage(source: ImageSource.camera);

    if (picked != null) {
      setState(() {
        _images.add(File(picked.path));
      });
    }
  }

  // 🖼 Gallery
  Future<void> _pickFromGallery() async {
    if (_images.length >= 5) return;

    final picked = await _picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        _images.add(File(picked.path));
      });
    }
  }

  // ❌ Remove Image
  void _removeImage(int index) {
    setState(() {
      _images.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      // ✅ WHITE CARD
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔝 HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Received Photos",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Text(
                  "Max 5 Photos (${_images.length}/5)",
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // 🔲 GRID
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _images.length + 2,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                // 📸 CAMERA CARD
                if (index == _images.length) {
                  return _optionCard(
                    icon: Icons.camera_alt,
                    text: "Take Photo",
                    onTap: _pickFromCamera,
                  );
                }

                // 🖼 GALLERY CARD
                if (index == _images.length + 1) {
                  return _optionCard(
                    icon: Icons.image,
                    text: "Choose from Gallery",
                    onTap: _pickFromGallery,
                  );
                }

                // 🖼 IMAGE CARD
                return Card(
                  color: Colors.white,
                  // ✅ WHITE
                  elevation: 2,
                  shadowColor: Colors.black12,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          _images[index],
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),

                      // ❌ REMOVE BUTTON
                      Positioned(
                        top: 5,
                        right: 5,
                        child: GestureDetector(
                          onTap: () => _removeImage(index),
                          child: Container(
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                            padding: const EdgeInsets.all(4),
                            child: const Icon(Icons.close, size: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // 🔲 OPTION CARD
  Widget _optionCard({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        color: Colors.white,
        // ✅ WHITE
        elevation: 1.5,
        shadowColor: Colors.black12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.deepPurple, size: 26),
            const SizedBox(height: 6),
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}
