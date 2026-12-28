import 'package:material_ui/material_ui.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          "Explore Handicrafts",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF264D3B),
          ),
        ),

        const SizedBox(height: 20),

        categoryCard(
          "Woodcraft",
          "Hand-carved wooden products",
          "assets/images/wooden_bowl.png",
        ),

        categoryCard(
          "Pottery",
          "Traditional handmade clay products",
          "assets/images/clay_vase.png",
        ),

        categoryCard(
          "Textiles",
          "Traditional Nepali fabrics and bags",
          "assets/images/dhaka_bag.png",
        ),

        categoryCard(
          "Statues",
          "Handcrafted decorative statues",
          "assets/images/buddha_statue.png",
        ),
      ],
    );
  }

  Widget categoryCard(String title, String description, String image) {
    return Card(
      color: Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Image.asset(image, height: 60, width: 60, fit: BoxFit.cover),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
      ),
    );
  }
}
