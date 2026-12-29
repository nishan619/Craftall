import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  PageController pageController = PageController();

  int currentPage = 0;

  void nextPage() {
    if (currentPage == 2) {
      Navigator.pushReplacementNamed(context, '/login');
    } else {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  Widget onboardingContent(
    IconData icon,
    String title,
    String description,
  ) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 200,
              width: 200,
              decoration: BoxDecoration(
                color: const Color(0xFFE0E9DD),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Icon(
                icon,
                size: 100,
                color: const Color(0xFF264D3B),
              ),
            ),

            const SizedBox(height: 35),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF264D3B),
              ),
            ),

            const SizedBox(height: 15),

            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF795548),
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3E9),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        '/login',
                      );
                    },
                    child: const Text(
                      "Skip",
                      style: TextStyle(
                        color: Color(0xFF264D3B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              Expanded(
                child: PageView(
                  controller: pageController,
                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                  children: [
                    onboardingContent(
                      Icons.shopping_bag_outlined,
                      "Discover Handicrafts",
                      "Explore authentic handmade Nepali products.",
                    ),

                    onboardingContent(
                      Icons.handshake_outlined,
                      "Support Local Artisans",
                      "Connect with talented artisans and support local craftsmanship.",
                    ),

                    onboardingContent(
                      Icons.local_shipping_outlined,
                      "Shop with Ease",
                      "Discover, order and track your favourite handicrafts.",
                    ),
                  ],
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Container(
                    height: 8,
                    width: currentPage == index ? 25 : 8,
                    margin: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: currentPage == index
                          ? const Color(0xFF264D3B)
                          : const Color(0xFFD1D5C9),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF264D3B),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: nextPage,
                  child: Text(
                    currentPage == 2 ? "Get Started" : "Next",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}