import 'package:flutter/material.dart';
import '../services/auth/auth_service.dart';
import '../components/my_button.dart';
import '../components/my_textfield.dart';

class RegisterPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();
  final TextEditingController _confirm_pwController = TextEditingController();
  final void Function()? onTap;

  RegisterPage({super.key, required this.onTap});

  void register(BuildContext context) async {
    final auth = AuthService();
    if (_pwController.text == _confirm_pwController.text) {
      try {
        await auth.signUpWithEmailPassword(_emailController.text, _pwController.text);
      } catch (e) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text("Error", style: TextStyle(color: Colors.pink[700])),
            content: Text(e.toString()),
          ),
        );
      }
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text("Error", style: TextStyle(color: Colors.pink[700])),
          content: const Text("Passwords don't match!"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5F5),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: Colors.deepPurple.withOpacity(0.2), blurRadius: 20, spreadRadius: 2)
                  ],
                ),
                child: const Icon(Icons.person_add_alt_1_rounded, size: 80, color: Color(0xFFFF76D3)),
              ),
              const SizedBox(height: 30),
              Text(
                "Create Account",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.pink[900]),
              ),
              const SizedBox(height: 10),
              Text("Join the INAI team", style: TextStyle(color: Colors.pink[300], fontSize: 16)),
              const SizedBox(height: 40),

              MyTextField(hintText: "Email", obscuretext: false, controller: _emailController),
              const SizedBox(height: 15),
              MyTextField(hintText: "Password", obscuretext: true, controller: _pwController),
              const SizedBox(height: 15),
              MyTextField(hintText: "Confirm password", obscuretext: true, controller: _confirm_pwController),

              const SizedBox(height: 30),
              MyButton(text: "Register", onTap: () => register(context)),

              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account? ", style: TextStyle(color: Colors.pink[700])),
                  GestureDetector(
                    onTap: onTap,
                    child: const Text("Login now", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFF76D3))),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}