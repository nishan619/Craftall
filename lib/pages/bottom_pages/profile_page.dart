import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(25),
      children: [
        const CircleAvatar(
          radius: 50,
          backgroundColor: Color(0xFF264D3B),
          child: Icon(Icons.person, size: 60, color: Colors.white),
        ),

        const SizedBox(height: 15),

        const Text(
          "Demo Buyer",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        const Text(
          "buyer@example.com",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey),
        ),

        const SizedBox(height: 30),

        const Card(
          color: Colors.white,
          child: ListTile(
            leading: Icon(Icons.person_outline),
            title: Text("Full Name"),
            subtitle: Text("Demo Buyer"),
          ),
        ),

        const Card(
          color: Colors.white,
          child: ListTile(
            leading: Icon(Icons.email_outlined),
            title: Text("Email"),
            subtitle: Text("buyer@example.com"),
          ),
        ),

        const Card(
          color: Colors.white,
          child: ListTile(
            leading: Icon(Icons.shopping_bag_outlined),
            title: Text("Account Type"),
            subtitle: Text("Buyer"),
          ),
        ),

        const SizedBox(height: 25),

        ElevatedButton(
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/login',
              (route) => false,
            );
          },
          child: const Text("Logout"),
        ),
      ],
    );
  }
}
