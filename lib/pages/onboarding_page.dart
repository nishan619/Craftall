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
    return Container(
      padding: const EdgeInsets.all(25),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 180,
            width: 180,
            color: const Color(0xFFEEF4FF),
            alignment: Alignment.center,
            child: Icon(
              icon,
              size: 100,
              color: const Color(0xFF2B6FE8),
            ),
          ),

          const SizedBox(height: 35),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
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
                    child: const Text("Skip"),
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
                    height: 10,
                    width: 10,
                    margin: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: currentPage == index
                          ? const Color(0xFF2B6FE8)
                          : Colors.grey.shade300,
                    ),
                  );
                }),
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: nextPage,
                child: Text(
                  currentPage == 2
                      ? "Get Started"
                      : "Next",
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
