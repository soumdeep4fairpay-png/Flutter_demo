import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'package:demo/components/custom_text_field.dart';
import 'package:demo/screens/profile_showing.dart';
import '../models/user_models.dart';
import '../services/user_services.dart';
import '../components/success_dialog.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _confirmpasswordController = TextEditingController();
  bool _obscurePassword = true;
  int _passwordStrength = 0;

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    _ageController.dispose();
    _phoneController.dispose();
    _confirmpasswordController.dispose();
    super.dispose();
  }

  void _onPasswordChanged(String value) {
    int strength = 0;
    if (value.length >= 6) strength = 1;
    if (value.length >= 10 &&
        value.contains(RegExp(r'[A-Z]')) &&
        value.contains(RegExp(r'[0-9]'))) strength = 2;
    setState(() => _passwordStrength = strength);
  }

  Future<void> _signUp() async {
    if (_formKey.currentState?.validate() ?? false) {
      UserModel newUser = UserModel(
        name: _nameController.text,
        email: _emailController.text,
        password: _passwordController.text,
        age: _ageController.text,
        phone: _phoneController.text,
      );
      await UserServices.saveUser(newUser);

      if (mounted) {
        showSuccessDialog(
          context,
          newUser,
          () {
            Navigator.of(context).pop(); // Close the dialog
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const LoginScreen(),
              ),
            );
          },
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            // ── Gradient Header ──────────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 52, bottom: 50, left: 22, right: 22),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4B3FE4), Color(0xFF7B5CE5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.white70, size: 18),
                        onPressed: () => Navigator.pop(context),
                      ),
                      Row(
                        children: [
                          const Text(
                            "Already have an account? ",
                            style: TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const LoginScreen(),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                "Sign in",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    "Jobsly",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),

            // ── Layered Cards ────────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Front white card
                    Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(28),
                          topRight: Radius.circular(28),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 30, 24, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Get started free.",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF1A1A2E),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              "Free forever. No credit card needed.",
                              style: TextStyle(fontSize: 13, color: Color(0xFF9E9EAE)),
                            ),
                            const SizedBox(height: 22),

                            customTextField(
                              controller: _nameController,
                              label: "Your name",
                              validator: (String? value) {
                                if (value == null || value.isEmpty) {
                                  return "Please enter your name";
                                }
                                if (value.trim().length < 2) {
                                  return "Name must be at least 2 characters";
                                }
                                return null;
                              },
                              autoValidateMode: AutovalidateMode.onUserInteraction,
                            ),
                            const SizedBox(height: 11),

                            customTextField(
                              controller: _emailController,
                              label: "Email Address",
                              keyboardType: TextInputType.emailAddress,
                              validator: (String? value) {
                                if (value == null || value.isEmpty) {
                                  return "Please enter your email address";
                                }
                                final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
                                if (!emailRegex.hasMatch(value)) {
                                  return "Please enter a valid email address";
                                }
                                return null;
                              },
                              autoValidateMode: AutovalidateMode.onUserInteraction,
                            ),
                            const SizedBox(height: 11),

                            customTextField(
                              controller: _ageController,
                              label: "Age",
                              keyboardType: TextInputType.number,
                              validator: (String? value) {
                                if (value == null || value.isEmpty) {
                                  return "Please enter your age";
                                }
                                return null;
                              },
                              autoValidateMode: AutovalidateMode.onUserInteraction,
                            ),
                            const SizedBox(height: 11),

                            customTextField(
                              controller: _phoneController,
                              label: "Phone Number",
                              keyboardType: TextInputType.phone,
                              validator: (String? value) {
                                if (value == null || value.isEmpty) {
                                  return "Please enter your phone number";
                                }
                                return null;
                              },
                              autoValidateMode: AutovalidateMode.onUserInteraction,
                            ),
                            const SizedBox(height: 11),

                            customTextField(
                              controller: _confirmpasswordController,
                              label: "Confirm password",
                              validator: (String? value) {
                                if (_passwordController.text != value) {
                                  return "Password doesnt match";
                                }
                                else {
                                  return null;
                                }
                              },
                              autoValidateMode: AutovalidateMode.onUserInteraction,
                            ),
                            const SizedBox(height: 11),

                            customTextField(
                              controller: _passwordController,
                              label: "Password",
                              obscure: _obscurePassword,
                              onChanged: _onPasswordChanged,
                              suffix: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  ..._strengthBars(),
                                  const SizedBox(width: 4),
                                  if (_passwordController.text.isNotEmpty)
                                    Text(
                                      _strengthLabel(),
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: _strengthColor(),
                                      ),
                                    ),
                                  IconButton(
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      color: const Color(0xFF9E9EAE),
                                      size: 18,
                                    ),
                                    onPressed: () =>
                                        setState(() => _obscurePassword = !_obscurePassword),
                                  ),
                                ],
                              ),

                              validator: (String? value) {
                                if (value == null || value.isEmpty) {
                                  return "Please enter a password";
                                }
                                if (value.length < 6) {
                                  return "Password must be at least 6 characters";
                                }
                                return null;
                              },
                              autoValidateMode: AutovalidateMode.onUserInteraction,
                            ),
                            const SizedBox(height: 20),

                            _buildGradientButton(label: "Sign up", onTap: _signUp),
                            const SizedBox(height: 18),

                            _buildDivider("Or sign up with"),
                            const SizedBox(height: 14),

                            _buildSocialRow(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _strengthBars() {
    return List.generate(3, (i) {
      final color =
      i < _passwordStrength + 1 ? _strengthColor() : const Color(0xFFEAEAF2);
      return Container(
        width: 15,
        height: 3,
        margin: const EdgeInsets.only(right: 3),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)),
      );
    });
  }

  Color _strengthColor() {
    switch (_passwordStrength) {
      case 0:
        return const Color(0xFFFF4D4D);
      case 1:
        return const Color(0xFFFFAA00);
      case 2:
        return const Color(0xFF2ECC71);
      default:
        return const Color(0xFFEAEAF2);
    }
  }

  String _strengthLabel() {
    switch (_passwordStrength) {
      case 0:
        return "Weak";
      case 1:
        return "Medium";
      case 2:
        return "Strong";
      default:
        return "";
    }
  }

  Widget _buildGradientButton({required String label, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 48,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF5B4FE9), Color(0xFFB06BE4)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6B5CE7).withOpacity(0.35),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDivider(String text) {
    return Row(
      children: [
        const Expanded(child: Divider(color: Color(0xFFEAEAF2))),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(text, style: const TextStyle(fontSize: 12, color: Color(0xFF9E9EAE))),
        ),
        const Expanded(child: Divider(color: Color(0xFFEAEAF2))),
      ],
    );
  }

  Widget _buildSocialRow() {
    return Row(
      children: [
        Expanded(
          child: _socialButton(
            icon: Icons.g_mobiledata_rounded,
            label: "Google",
            iconColor: Colors.red,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _socialButton(
            icon: Icons.facebook_rounded,
            label: "Facebook",
            iconColor: const Color(0xFF1877F2),
          ),
        ),
      ],
    );
  }

  Widget _socialButton(
      {required IconData icon, required String label, required Color iconColor}) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFEAEAF2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor, size: 22),
          const SizedBox(width: 7),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A2E),
            ),
          ),
        ],
      ),
    );
  }
}
