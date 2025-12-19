import 'package:flutter/material.dart';
import '../../widgets/misc/custom_appbar.dart';
import '../../widgets/inputs/custom_text_field.dart';
import '../../widgets/buttons/primary_button.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailController = TextEditingController();

  bool isEmailValid = false;
  String? emailError;

  void validateEmail(String value) {
    if (value.isEmpty) {
      emailError = null;
      isEmailValid = false;
    } else if (!RegExp(r"^[\w\.-]+@[\w\.-]+\.\w+$").hasMatch(value)) {
      emailError = "Not a valid email address. Should be your@email.com";
      isEmailValid = false;
    } else {
      emailError = null;
      isEmailValid = true;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: const CustomAppBar(
        leftIcon: "assets/icons/back.svg",
        showBack: true,
      ),

      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Forgot password",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'metropolis',
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 80),

              const Text(
                "Please, enter your email address. You will receive a link to create a new password via email.",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color.fromRGBO(34, 34, 34, 1),
                  fontFamily: 'metropolis',
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 10),
              CustomTextField(
                label: "Email",
                controller: emailController,
                isValid: isEmailValid,
                errorText: emailError,
                onChanged: validateEmail,
              ),

              const SizedBox(height: 25),

              PrimaryButton(
                text: "SEND",
                onTap: () {
                  validateEmail(emailController.text);

                  if (!isEmailValid) return;

                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
