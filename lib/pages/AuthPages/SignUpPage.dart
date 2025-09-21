import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/pages/AuthPages/LoginPage2.dart';
import 'package:tenders/pages/homePage.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});
  static String id = "SignUpPage";

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool isTermsAccepted = true;
  final List<String> roles = ["Boss", "Employee", "Manager"];

  // Error messages
  String? firstNameError;
  String? lastNameError;
  String? emailError;
  String? phoneError;
  String? passwordError;
  String? confirmPasswordError;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: BlocConsumer<AuthCubit, AuthStates>(
              listener: (context, state) {
                if (state is LogInFailed) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                } else if (state is LogInSuccess) {
                  Navigator.pushReplacementNamed(context, HomePage.id);
                }
              },
              builder: (context, state) {
                bool isLoading = state is LogInLoading;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.app_registration,
                      size: 60,
                      color: Colors.blue,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Create Account',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Sign up to get started',
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                    const SizedBox(height: 24),

                    _buildTextField(
                      controller: firstNameController,
                      label: "First Name",
                      hint: "Enter your first name",
                      errorText: firstNameError,
                      icon: Icons.person,
                    ),
                    const SizedBox(height: 16),

                    _buildTextField(
                      controller: lastNameController,
                      label: "Last Name",
                      hint: "Enter your last name",
                      errorText: lastNameError,
                      icon: Icons.person_outline,
                    ),
                    const SizedBox(height: 16),

                    _buildTextField(
                      controller: emailController,
                      label: "Email",
                      hint: "Enter your email",
                      errorText: emailError,
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),

                    _buildTextField(
                      controller: phoneController,
                      label: "Phone Number",
                      hint: "Enter your phone number",
                      errorText: phoneError,
                      icon: Icons.phone,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 16),

                    _buildTextField(
                      controller: passwordController,
                      label: "Password",
                      hint: "Enter your password",
                      errorText: passwordError,
                      icon: Icons.lock_outline,
                      obscureText: true,
                    ),
                    const SizedBox(height: 16),

                    _buildTextField(
                      controller: confirmPasswordController,
                      label: "Confirm Password",
                      hint: "Re-enter your password",
                      errorText: confirmPasswordError,
                      icon: Icons.lock_reset_outlined,
                      obscureText: true,
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () => _handleSignUp(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kThemeColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text(
                                "Sign Up",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: const [
                        Expanded(child: Divider()),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Text("or sign up via"),
                        ),
                        Expanded(child: Divider()),
                      ],
                    ),
                    const SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _socialButton("G", Colors.red),
                        _socialButton("f", Colors.blue),
                        _socialButton("", Colors.black),
                      ],
                    ),
                    const SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Already have an account? "),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacementNamed(
                              context,
                              LoginPage2.id,
                            );
                          },
                          child: const Text(
                            "Sign In",
                            style: TextStyle(color: Color(0xFF1976D2)),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    String? errorText,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            labelText: label,
            hintText: hint,
            prefixIcon: Icon(icon),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4.0, left: 8.0),
            child: Text(
              errorText,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }

  void _handleSignUp(BuildContext context) {
    setState(() {
      firstNameError = firstNameController.text.isEmpty
          ? "First name is required"
          : null;
      lastNameError = lastNameController.text.isEmpty
          ? "Last name is required"
          : null;

      String emailText = emailController.text.trim();
      if (emailText.isEmpty) {
        emailError = "Email is required";
      } else if (!RegExp(
        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
      ).hasMatch(emailText)) {
        emailError = "Enter a valid email";
      } else {
        emailError = null;
      }

      phoneError = phoneController.text.isEmpty
          ? "Phone number is required"
          : null;
      passwordError = passwordController.text.isEmpty
          ? "Password is required"
          : null;
      confirmPasswordError = confirmPasswordController.text.isEmpty
          ? "Confirm your password"
          : (passwordController.text != confirmPasswordController.text
                ? "Passwords do not match!"
                : null);
    });

    if (firstNameError != null ||
        lastNameError != null ||
        emailError != null ||
        phoneError != null ||
        passwordError != null ||
        confirmPasswordError != null ||
        !isTermsAccepted) {
      return;
    }

    final cubit = context.read<AuthCubit>();
    cubit.register(
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      email: emailController.text.trim(),
      phoneNumber: phoneController.text.trim(),
      password: passwordController.text,
      confirmPassword: confirmPasswordController.text,
    );
  }

  Widget _socialButton(String text, Color color) {
    return Container(
      width: 50,
      height: 45,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(text, style: TextStyle(fontSize: 20, color: color)),
      ),
    );
  }
}
