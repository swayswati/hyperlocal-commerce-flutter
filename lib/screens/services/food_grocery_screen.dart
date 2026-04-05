import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class FoodGroceryScreen extends StatelessWidget {
  const FoodGroceryScreen({super.key});

  final List<Map<String, String>> foodPlaces = const [
    {
      "name": "Hotel Galaxy Residency",
      "type": "Restaurant",
      "distance": "1.2 km",
      "rating": "4.2",
      "image":
          "https://dynamic-media-cdn.tripadvisor.com/media/photo-o/10/e0/0c/40/hotel-galaxy-residency.jpg?w=800&h=800&s=1",
      "map": "https://maps.app.goo.gl/NspqLT69ky2EoNcb6",
    },
    {
      "name": "Sirvi Bandhu Mithai Wala",
      "type": "Sweet Shop",
      "distance": "0.7 km",
      "rating": "4.5",
      "image":
          "https://content.jdmagicbox.com/comp/pune/a4/020pxx20.xx20.180411222745.h6a4/catalogue/sirvi-bandhu-mithaiwale-wagholi-pune-sweet-shops-AD365NNNAD.jpg",
      "map": "https://maps.app.goo.gl/k9scejirRfzou5TaA",
    },
    {
      "name": "Jai Maa Dugen Juice Ani Fruit Center",
      "type": "Juice & Fruit Shop",
      "distance": "0.6 km",
      "rating": "4.3",
      "image":
          "https://content.jdmagicbox.com/comp/def_content/juice_centres/default-juice-centres-11.jpg",
      "map": "https://maps.app.goo.gl/j8pxCmpWoepcuzVs5",
    },
    {
      "name": "Natural Fresh Ice Cream",
      "type": "Ice Cream",
      "distance": "0.8 km",
      "rating": "4.6",
      "image":
          "https://b.zmtcdn.com/data/pictures/9/20288889/d743b3634c0ab9ccbbdef89c13ed1f66.jpg",
      "map": "https://maps.app.goo.gl/3rhnbyB9X1aDrp2h7",
    },
  ];

  Future<void> openMap(String url) async {
    final Uri uri = Uri.parse(url);

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Food & Grocery")),
      body: ListView.builder(
        itemCount: foodPlaces.length,
        itemBuilder: (context, index) {
          final place = foodPlaces[index];

          return Container(
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
              color: Colors.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔹 Image
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: Image.network(
                    place["image"]!,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                // 🔹 Details
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        place["name"]!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        "${place["type"]} • ${place["distance"]}",
                        style: const TextStyle(color: Colors.grey),
                      ),

                      const SizedBox(height: 6),

                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: Colors.orange,
                            size: 18,
                          ),
                          const SizedBox(width: 4),
                          Text(place["rating"]!),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // 🔹 Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            openMap(place["map"]!);
                          },
                          icon: const Icon(Icons.location_on),
                          label: const Text("Open in Google Maps"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
