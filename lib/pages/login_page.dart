import 'package:material_ui/material_ui.dart';
import '../viewmodels/auth_viewmodel.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final formKey = GlobalKey<FormState>();

  final AuthViewModel authViewModel = AuthViewModel();

  void login() {
    if (formKey.currentState!.validate()) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/dashboard',
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),

            child: Form(
              key: formKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 100),

                  const Text(
                    "Craftall",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2B6FE8),
                    ),
                  ),

                  const Text(
                    "Login to your account",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 35),

                  TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      hintText: "Email",
                    ),
                    validator: authViewModel.validateEmail,
                  ),

                  const SizedBox(height: 15),

                  TextFormField(
                    obscureText: true,
                    decoration: const InputDecoration(
                      hintText: "Password",
                    ),
                    validator: authViewModel.validatePassword,
                  ),

                  const SizedBox(height: 25),

                  ElevatedButton(
                    onPressed: login,
                    child: const Text("Login"),
                  ),

                  TextButton(
                    onPressed: () async {
                      final registered = await Navigator.pushNamed(
                        context,
                        '/signup',
                      );

                      if (!mounted) return;

                      if (registered == true) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Demo signup complete. No account created.",
                            ),
                          ),
                        );
                      }
                    },
                    child: const Text(
                      "New to Craftall? Register",
                      style: TextStyle(
                        color: Color(0xFF2B6FE8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
