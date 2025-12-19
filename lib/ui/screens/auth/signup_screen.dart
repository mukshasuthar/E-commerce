import 'package:flutter/material.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/inputs/custom_text_field.dart';
import '../../widgets/bottom_nav/custom_bottom_nav.dart';
import '../../widgets/misc/custom_appbar.dart';
import '../../widgets/misc/social_button.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../data/services/google_login_service.dart';
import '../../../data/services/auth_services/signup_services.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final username = TextEditingController();
  final password = TextEditingController();
  final age = TextEditingController();
  final GoogleLoginService _googleLoginService = GoogleLoginService();
  final SignupApi _authApi = SignupApi();

  bool isusernameValid = false;
  String? usernameError;

  bool ispasswordValid = false;
  String? passwordError;

  bool isAgeValid = false;
  String? ageError;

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

  void validateAge(String value) {
    if (value.isEmpty) {
      ageError = "Enter your age";
      isAgeValid = false;
    } else if (value.length < 2) {
      ageError = "Age must be a 2 number required";
      isAgeValid = false;
    } else {
      ageError = null;
      isAgeValid = true;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(249, 249, 249, 1),
      appBar: CustomAppBar(
        leftIcon: "assets/icons/Chevron.svg",
        showBack: true,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(bottom: 60),
                child: Text(
                  "Sign up",
                  style: TextStyle(
                    fontSize: 34,
                    fontFamily: 'metropolis',
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ),
              CustomTextField(
                label: "First Name",
                controller: username,
                isValid: isusernameValid,
                errorText: usernameError,
                onChanged: validateUsername,
              ),
              CustomTextField(
                label: "password",
                // obscure: true,
                controller: password,
                isValid: ispasswordValid,
                errorText: passwordError,
                onChanged: validatePassword,
              ),
              CustomTextField(
                label: "Age",
                controller: age,
                isValid: isAgeValid,
                keyboardType: TextInputType.number,
                errorText: ageError,
                onChanged: validateAge,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/login'),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Already have an account?",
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
              const SizedBox(height: 20),
              PrimaryButton(
                text: "SIGN UP",
                isLoading: isLoading,
                onTap: isLoading
                    ? null
                    : () async {

                      setState(() => isLoading = true);

                        validateUsername(username.text);
                        validatePassword(password.text);
                        validateAge(age.text);

                        if (!isusernameValid || !ispasswordValid || !isAgeValid)
                          return;

                        bool success = await _authApi.signup(
                          username: username.text.trim(),
                          password: password.text.trim(),
                          age: int.parse(age.text.trim()),
                        );

                        if (success) {
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Signup Successful!")),
                          );

                          Navigator.pushReplacementNamed(context, '/login');
                        } else {
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(const SnackBar(content: Text("!")));
                        }
                        setState(() => isLoading = false);
                      },
              ),

              const SizedBox(height: 90),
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
                          MaterialPageRoute(builder: (_) => CustomBottomNav()),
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

                  SizedBox(width: 20),
                  SocialButton(iconPath: "assets/icons/facebook.svg"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
