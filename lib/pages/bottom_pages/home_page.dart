import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          "Welcome to Craftall!",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF264D3B),
          ),
        ),

        const SizedBox(height: 10),

        const Text(
          "Discover authentic handmade Nepali products.",
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),

        const SizedBox(height: 25),

        const Text(
          "Featured Products",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 15),

        productCard(
          "Wooden Carved Bowl",
          "Woodcraft",
          "Rs. 1,200",
          "assets/images/wooden_bowl.png",
        ),

        productCard(
          "Handmade Clay Vase",
          "Pottery",
          "Rs. 850",
          "assets/images/clay_vase.png",
        ),

        productCard(
          "Traditional Dhaka Bag",
          "Textiles",
          "Rs. 1,500",
          "assets/images/dhaka_bag.png",
        ),

        productCard(
          "Wooden Buddha Statue",
          "Woodcraft",
          "Rs. 2,500",
          "assets/images/buddha_statue.png",
        ),
      ],
    );
  }

  Widget productCard(String name, String category, String price, String image) {
    return Card(
      color: Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),

        leading: Image.asset(image, height: 60, width: 60, fit: BoxFit.cover),

        title: Text(name),

        subtitle: Text(category),

        trailing: Text(
          price,
          style: const TextStyle(
            color: Color(0xFF264D3B),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
