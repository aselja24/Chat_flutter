
import 'package:flutter/material.dart';
import '../Components/my_button.dart';
import '../Components/my_textfield.dart';
import '../services/auth/auth_service.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();
  final void Function()? onTap;

  LoginPage({super.key, required this.onTap});

  void login(BuildContext context) async {
    final authService = AuthService();
    try {
      await authService.signInWithEmailPassword(_emailController.text, _pwController.text);
    } catch (e) {
      showDialog(
          context: context,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text("Error", style: TextStyle(color: Colors.pink[700])),
            content: Text(e.toString()),
          )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5F5), // Light Purple Background
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: Colors.deepPurple.withOpacity(0.2), blurRadius: 20, spreadRadius: 2)
                  ],
                ),
                child:  Icon(Icons.auto_awesome_rounded, size: 80, color: Colors.pink[300]),
              ),
              const SizedBox(height: 30),
              Text(
                "Welcome Back",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.pink[900]),
              ),
              const SizedBox(height: 10),
              Text("Connect with your INAI team", style: TextStyle(color: Colors.pink[300], fontSize: 16)),
              const SizedBox(height: 50),

              MyTextField(hintText: "Email", obscuretext: false, controller: _emailController),
              const SizedBox(height: 15),
              MyTextField(hintText: "Password", obscuretext: true, controller: _pwController),

              const SizedBox(height: 30),
              MyButton(text: "Sign In", onTap: () => login(context)),

              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Not a member? ", style: TextStyle(color: Colors.pink[700])),
                  GestureDetector(
                    onTap: onTap,
                    child: const Text("Register now", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFF76D3))),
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