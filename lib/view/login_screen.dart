import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:miniecommerce/core/widgets/password_text_field.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/widgets/email_text_field.dart';
import '../core/widgets/primary_button.dart';
import '../core/widgets/section_divider.dart';
import '../core/widgets/social_login_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacementNamed(context, "/bottom navigation");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
                constraints: BoxConstraints( minHeight: constraints.maxHeight),
            child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Hello Again!", style: AppTextStyles.heading),
                  const SizedBox(height: 8),
                  Text(
                    "Welcome back you've\nbeen missed!",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.subHeading,
                  ),

                  const SizedBox(height: 40),

                  CustomTextField( controller: emailController, hint: "Enter email"),
                  const SizedBox(height: 16),

                  PasswordTextField(hint: "Password", controller: passwordController),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text("Recovery Password"),
                    ),
                  ),

                  const SizedBox(height: 20),

                  PrimaryButton(title: "Sign in", onTap: () {
                    login();
                  }),

                  const SizedBox(height: 30),
                  const SectionDivider(text: "or continue with"),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SocialLoginButton(
                        icon: FontAwesomeIcons.google,
                        onTap: () {},
                      ),
                      SocialLoginButton(
                        icon: FontAwesomeIcons.apple,
                        onTap: () {},
                      ),
                      SocialLoginButton(
                        icon: FontAwesomeIcons.facebookF,
                        onTap: () {},
                      ),
                    ],
                  ),

                  SizedBox(height: 80,),
                  RichText(
                    text: const TextSpan(
                      text: "Not a member? ",
                      style: TextStyle(color: Colors.black54),
                      children: [
                        TextSpan(
                          text: "Register now",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      ],
                    ),
                  ),

                ],
              ),
            ),
          ),
            ),
          );
        },),
      ),
    );
  }
}
