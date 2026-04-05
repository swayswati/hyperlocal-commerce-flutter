import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class NearbyOffersScreen extends StatelessWidget {
  const NearbyOffersScreen({super.key});

  final List<Map<String, String>> offers = const [
    {
      "name": "The Medals Cake Shop",
      "type": "Bakery",
      "distance": "0.8 km",
      "rating": "4.5",
      "image": "https://images.unsplash.com/photo-1578985545062-69928b1d9587",
      "map": "https://maps.app.goo.gl/njSNhhjYLhLmTjMg9",
    },
    {
      "name": "MOJO Pizza",
      "type": "Pizza Restaurant",
      "distance": "1.0 km",
      "rating": "4.4",
      "image":
          "https://b.zmtcdn.com/data/pictures/1/18687401/b0fac4f5f7ab9eea71df22afcb2aa8ec_o2_featured_v2.jpg",
      "map": "https://maps.app.goo.gl/iWv5YaT25NG8pgGi9",
    },
    {
      "name": "New Kathiyawadi Dhaba",
      "type": "Restaurant",
      "distance": "1.2 km",
      "rating": "4.3",
      "image":
          "https://content.jdmagicbox.com/v2/comp/palghar/h2/022pxx22.xx22.190523143507.w4h2/catalogue/new-kathiyawadi-dhaba-nalasopara-east-palghar-gujarati-restaurants-pmxrc1i9no-250.jpg",
      "map": "https://maps.app.goo.gl/MGe8N1kNkasUxaRX9",
    },
    {
      "name": "Moksh Salon",
      "type": "Salon",
      "distance": "0.9 km",
      "rating": "4.6",
      "image":
          "https://images.jdmagicbox.com/v2/comp/palghar/r2/022pxx22.xx22.230217121643.h2r2/catalogue/exquise-salon-capital-mall-palghar-nail-spas-visc5hddh7-250.jpg",
      "map": "https://maps.app.goo.gl/9Dew7n55fmVYY56B7",
    },
  ];

  Future<void> openMap(String url) async {
    final Uri uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nearby Offers")),
      body: ListView.builder(
        itemCount: offers.length,
        itemBuilder: (context, index) {
          final offer = offers[index];
          return _buildCard(offer, Icons.local_offer);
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
