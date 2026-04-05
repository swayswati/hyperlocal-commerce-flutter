import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LocalShopsScreen extends StatelessWidget {
  const LocalShopsScreen({super.key});

  final List<Map<String, String>> shops = const [
    {
      "name": "Lalit Medical & General Store",
      "type": "Medical Store",
      "distance": "0.5 km",
      "rating": "4.4",
      "image":
          "https://content3.jdmagicbox.com/v2/comp/palghar/b1/022pxx22.xx22.130426170859.j0b1/catalogue/lalit-medical-and-general-stores-nalasopara-east-palghar-chemists-2m3kij75wz.jpg",
      "map": "https://maps.app.goo.gl/q1gyjuDQv6r7Esds7",
    },
    {
      "name": "Bombay Novelty",
      "type": "Stationery",
      "distance": "0.8 km",
      "rating": "4.2",
      "image": "https://images.unsplash.com/photo-1588072432836-e10032774350",
      "map": "https://maps.app.goo.gl/ZXcWh3sFhCfVe8tg8",
    },
    {
      "name": "Rajput Dairy",
      "type": "Dairy Shop",
      "distance": "0.6 km",
      "rating": "4.3",
      "image":
          "https://content.jdmagicbox.com/v2/comp/palghar/t9/022pxx22.xx22.140328165139.i3t9/catalogue/rajputji-and-company-pvt-ltd-vasai-east-palghar-milk-dairy-4hg5wf3.jpg",
      "map": "https://maps.app.goo.gl/MHFfCrhgJABBrhMh7",
    },
  ];

  Future<void> openMap(String url) async {
    final Uri uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Local Shops")),
      body: ListView.builder(
        itemCount: shops.length,
        itemBuilder: (context, index) {
          final shop = shops[index];

          return _buildCard(shop, Icons.store);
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
