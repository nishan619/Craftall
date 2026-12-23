import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Craftall"),
        backgroundColor: const Color(0xFF2B6FE8),
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),

      body: Container(
        width: double.infinity,
        color: Colors.white,
      ),
    );
  }
}
