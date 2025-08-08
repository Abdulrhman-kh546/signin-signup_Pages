import 'package:flutter/material.dart';
import 'package:frontend/pages/HomePageInApp.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _showEmailError = false;
  bool _showPasswordError = false;

  String? _emailErrorText;
  String? _passwordErrorText;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/img1.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // White Form Box
          Center(
            child: SingleChildScrollView(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 24),
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(230, 255, 255, 255),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Title
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Sign',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff0A9184),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'In',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Color(0xffEBAC20),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 30),

                      // Email Field with Error Message
                      _buildInputField(
                        controller: _emailController,
                        icon: Icons.email,
                        hintText: 'Email',
                        keyboardType: TextInputType.emailAddress,
                        obscureText: false,
                        errorText: _showEmailError ? _emailErrorText : null,
                      ),

                      SizedBox(height: 8),

                      // Password Field with Error Message
                      _buildInputField(
                        controller: _passwordController,
                        icon: Icons.lock,
                        hintText: 'Password',
                        obscureText: true,
                        errorText: _showPasswordError
                            ? _passwordErrorText
                            : null,
                      ),

                      SizedBox(height: 8),

                      // Sign up link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            " Don’t have an account? ",
                            style: TextStyle(color: Colors.black87),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, '/signup');
                            },
                            child: Text(
                              " Sign up.",
                              style: TextStyle(
                                color: Color(0xffEBAC20),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 60),

                      // Login Button
                      _buildCustomButton(
                        context: context,
                        text: "Login",
                        onPressed: () {
                          setState(() {
                            _showEmailError = false;
                            _showPasswordError = false;
                            _emailErrorText = null;
                            _passwordErrorText = null;

                            String email = _emailController.text.trim();
                            String password = _passwordController.text.trim();

                            if (email.isEmpty) {
                              _showEmailError = true;
                              _emailErrorText = "Email is required";
                            } else if (!RegExp(
                              r'^[^@]+@[^@]+\.[^@]+',
                            ).hasMatch(email)) {
                              _showEmailError = true;
                              _emailErrorText = "Enter a valid email";
                            }

                            if (password.isEmpty) {
                              _showPasswordError = true;
                              _passwordErrorText = "Password is required";
                            } else if (password.length < 6) {
                              _showPasswordError = true;
                              _passwordErrorText =
                                  "Password must be at least 6 characters";
                            }

                            if (!_showEmailError && !_showPasswordError) {
                              Navigator.pushReplacementNamed(context, '/tournament');

                            }
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Floating CircleAvatar (Logo)
          Positioned(
            top: 134,
            left: 150,
            child: CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("assets/LogoImg.jpg"),
            ),
          ),
        ],
      ),
    );
  }

  // Custom Input Field Builder
  Widget _buildInputField({
    required IconData icon,
    required String hintText,
    required TextEditingController controller,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 245, 243, 243),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              prefixIcon: Container(
                padding: EdgeInsets.all(12),
                child: Icon(icon, color: Colors.white),
                decoration: BoxDecoration(
                  color: Color(0xff0A9184),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8),
                    bottomLeft: Radius.circular(8),
                  ),
                ),
              ),
              hintText: hintText,
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 12),
            child: Text(
              errorText,
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }

  // Custom Button
  Widget _buildCustomButton({
    required BuildContext context,
    required String text,
    required VoidCallback onPressed,
  }) {
    return Align(
      alignment: Alignment.centerRight,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xffEBAC20),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 30),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          elevation: 4,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(width: 8),
            Text(
              text,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                fontFamily: "Raleway",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
