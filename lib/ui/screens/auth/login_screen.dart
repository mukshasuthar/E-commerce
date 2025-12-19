import 'package:flutter/material.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/inputs/custom_text_field.dart';
import '../../widgets/bottom_nav/custom_bottom_nav.dart';
import '../../widgets/misc/social_button.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../data/services/google_login_service.dart';
import '../../../data/services/auth_services/login_services.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static String get routeName => '/login';
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final username = TextEditingController();
  final password = TextEditingController();
  final GoogleLoginService _googleLoginService = GoogleLoginService();
  final LoginApi _authApi = LoginApi();

  bool isusernameValid = false;
  String? usernameError;
  
  bool ispasswordValid = false;
  String? passwordError;

  bool isLoading = false;

  void validateUsername(String value) {
    if (value.isEmpty) {
      usernameError = "Enter your Username name";
      isusernameValid = false;
    } else if (value.length < 3) {
      usernameError = "Enter a username 3 characters required";
      isusernameValid = false;
    } else {
      usernameError = null;
      isusernameValid = true;
    }
    setState(() {});
  }

  void validatePassword(String value) {
    if (value.isEmpty) {
      passwordError = "Please enter your password";
      ispasswordValid = false;
    } else if (value.length < 8) {
      passwordError = "Minimum 8 characters required";
      ispasswordValid = false;
    } else {
      passwordError = null;
      ispasswordValid = true;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(249, 249, 249, 1),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 80),

                const Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'metropolis',
                  ),
                ),
                const SizedBox(height: 40),

                CustomTextField(
                  label: "Username",
                  controller: username,
                  isValid: isusernameValid,
                  errorText: usernameError,
                  onChanged: validateUsername,
                ),

                CustomTextField(
                  label: "Password",
                  controller: password,
                  obscure: true,
                  isValid: ispasswordValid,
                  errorText: passwordError,
                  onChanged: validatePassword,
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/forgot'),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Forgot your password?",
                          style: TextStyle(
                            color: Color.fromRGBO(34, 34, 34, 1),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 6),
                        SvgPicture.asset(
                          "assets/icons/round-arrow_right_alt-24px.svg",
                          width: 24,
                          height: 24,
                          color: Color.fromRGBO(219, 48, 34, 1),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                PrimaryButton(
                  text: "LOGIN",
                  isLoading: isLoading,
                  onTap: isLoading
                      ? null
                      : () async {
                          setState(() => isLoading = true);

                          validateUsername(username.text);
                          validatePassword(password.text);

                          if (!isusernameValid || !ispasswordValid) {
                            setState(() => isLoading = false);
                            return;
                          }

                          final user = await _authApi.login(
                            username: username.text.trim(),
                            password: password.text.trim(),
                          );

                          if (!context.mounted) return;

                          if (user != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Login Successful!"),
                              ),
                            );

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CustomBottomNav(),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Wrong Email or Password!"),
                              ),
                            );
                          }

                          setState(() => isLoading = false);
                        },
                ),

                const SizedBox(height: 22),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account? ",
                      style: TextStyle(
                        color: Color.fromRGBO(106, 106, 106, 1),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/signup'),
                      child: const Text(
                        "Signup",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontFamily: 'metropolis',
                          fontSize: 12,
                          color: Color.fromRGBO(0, 0, 0, 1),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 100),

                const Center(
                  child: Text(
                    "Or login with social account",
                    style: TextStyle(
                      fontSize: 14,
                      color: Color.fromRGBO(34, 34, 34, 1),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () async {
                        String? error = await _googleLoginService
                            .signInWithGoogle();

                        if (error == null) {
                          if (!context.mounted) return;
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CustomBottomNav(),
                            ),
                          );
                        } else {
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(error)));
                        }
                      },
                      child: const SocialButton(
                        iconPath: "assets/icons/Group.svg",
                      ),
                    ),
                    const SizedBox(width: 16),
                    SocialButton(iconPath: "assets/icons/facebook.svg"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}