import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _nameError;
  String? _mobileError;
  String? _emailError;
  String? _passwordError;

  void _validateAndSubmit() {
    setState(() {
      _nameError = null;
      _mobileError = null;
      _emailError = null;
      _passwordError = null;

      if (_nameController.text.trim().isEmpty) {
        _nameError = 'Name is required';
      }

      if (_mobileController.text.trim().isEmpty) {
        _mobileError = 'Mobile number is required';
      } else if (!RegExp(r'^[0-9]{10}$').hasMatch(_mobileController.text)) {
        _mobileError = 'Enter a valid 10-digit mobile number';
      }

      if (_emailController.text.trim().isEmpty) {
        _emailError = 'Email is required';
      } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(_emailController.text)) {
        _emailError = 'Enter a valid email address';
      }

      if (_passwordController.text.isEmpty) {
        _passwordError = 'Password is required';
      } else if (_passwordController.text.length < 6) {
        _passwordError = 'Password must be at least 6 characters';
      }

      if (_nameError == null &&
          _mobileError == null &&
          _emailError == null &&
          _passwordError == null) {
        // All valid — proceed
        print("Signup Successful");
        print("Name: ${_nameController.text}");
        print("Mobile: ${_mobileController.text}");
        print("Email: ${_emailController.text}");
        print("Password: ${_passwordController.text}");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 🔹 Background image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/img1.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 Positioned logo
          const Positioned(
            top: 134,
            left: 150,
            child: CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("assets/LogoImg.jpg"),
            ),
          ),

          // 🔹 Main form container pushed to bottom
          Column(
            children: [
              const Spacer(),

              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 200),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(230, 255, 255, 255),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // 🔹 Title: "Sign Up"
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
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
                            'Up',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Color(0xffEBAC20),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // 🔹 Input fields with error messages
                      _buildInputField(
                        controller: _nameController,
                        icon: Icons.person,
                        hintText: 'Full Name',
                        errorText: _nameError,
                      ),
                      _buildInputField(
                        controller: _mobileController,
                        icon: Icons.phone,
                        hintText: 'Mobile Number',
                        keyboardType: TextInputType.phone,
                        errorText: _mobileError,
                      ),
                      _buildInputField(
                        controller: _emailController,
                        icon: Icons.email,
                        hintText: 'Email',
                        keyboardType: TextInputType.emailAddress,
                        errorText: _emailError,
                      ),
                      _buildInputField(
                        controller: _passwordController,
                        icon: Icons.lock,
                        hintText: 'Password',
                        obscureText: true,
                        errorText: _passwordError,
                      ),

                      const SizedBox(height: 10),

                      // 🔹 Log in link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Text(
                            " Have an account? ",
                            style: TextStyle(color: Colors.black87),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, '/login');
                            },
                            child: const Text(
                              " Log in.",
                              style: TextStyle(
                                color: Color(0xffEBAC20),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // 🔹 Sign Up button
                      _buildCustomButton(
                        context: context,
                        text: "Sign Up",
                        onPressed: _validateAndSubmit,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 🔸 Reusable input field builder with external error display
  Widget _buildInputField({
    required TextEditingController controller,
    required IconData icon,
    required String hintText,
    String? errorText,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 4),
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
                padding: const EdgeInsets.all(12),
                child: Icon(icon, color: Colors.white),
                decoration: const BoxDecoration(
                  color: Color(0xff0A9184),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8),
                    bottomLeft: Radius.circular(8),
                  ),
                ),
              ),
              hintText: hintText,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(left: 12, bottom: 8),
            child: Text(
              errorText,
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }

  // 🔸 Custom styled Sign Up button
  static Widget _buildCustomButton({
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
            const SizedBox(width: 8),
            Text(
              text,
              style: const TextStyle(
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
