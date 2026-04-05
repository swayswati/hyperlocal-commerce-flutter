import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeServicesScreen extends StatelessWidget {
  const HomeServicesScreen({super.key});

  final List<Map<String, String>> services = const [
    {
      "name": "Jain Sushila Mukesh",
      "type": "Electrician / Electronics",
      "distance": "0.9 km",
      "rating": "4.3",
      "image": "https://images.unsplash.com/photo-1581578731548-c64695cc6952",
      "map": "https://maps.app.goo.gl/DdTpeXNBbhHRJhRL9",
    },
    {
      "name": "Crown Furniture",
      "type": "Furniture",
      "distance": "1.1 km",
      "rating": "4.4",
      "image": "https://images.unsplash.com/photo-1586023492125-27b2c045efd7",
      "map": "https://maps.app.goo.gl/fQiTvNStNYCffAxf8",
    },
    {
      "name": "Garvik Photo Studio",
      "type": "Photo Studio",
      "distance": "0.7 km",
      "rating": "4.5",
      "image": "https://images.unsplash.com/photo-1516035069371-29a1b244cc32",
      "map": "https://maps.app.goo.gl/mWVtDoEMMrkFinhc7",
    },
    {
      "name": "Lenskart",
      "type": "Eye Optics",
      "distance": "1.0 km",
      "rating": "4.6",
      "image":
          "https://content.jdmagicbox.com/v2/comp/palghar/p4/022pxx22.xx22.240126101056.k5p4/catalogue/lenskart-vasai-east-palghar-optometrist-doctors-csxbv8a12g.jpg",
      "map": "https://maps.app.goo.gl/VFTEiSjnkPE8pqwn8",
    },
  ];

  Future<void> openMap(String url) async {
    final Uri uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Services")),
      body: ListView.builder(
        itemCount: services.length,
        itemBuilder: (context, index) {
          final service = services[index];
          return _buildCard(service, Icons.build);
        },
      ),
    );
  }

  Widget _buildCard(Map<String, String> data, IconData icon) {
    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8),
        ],
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            data["image"]!,
            height: 160,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                const SizedBox(height: 160, child: Icon(Icons.image)),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data["name"]!,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text("${data["type"]} • ${data["distance"]}"),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 16),
                    Text(data["rating"]!),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () => openMap(data["map"]!),
                  icon: const Icon(Icons.location_on),
                  label: const Text("Open in Google Maps"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
