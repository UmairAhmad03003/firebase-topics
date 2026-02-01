import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Screen")),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 150),
              Container(
                height: 60,
                width: double.infinity,
                color: Colors.amberAccent,
                child: Center(
                  child: TextFormField(
                    decoration: InputDecoration(labelText: "email"),
                  ),
                ),
              ),
              SizedBox(height: 30),
              Container(
                height: 60,
                width: double.infinity,
                color: Colors.amberAccent,
                child: Center(
                  child: TextFormField(
                    decoration: InputDecoration(labelText: "password"),
                  ),
                ),
              ),
              SizedBox(height: 60),
              Container(height: 50, width: double.infinity, color: Colors.blue),
            ],
          ),
        ),
      ),
    );
  }
}
