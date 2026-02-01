import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class VerfiyEmailData extends StatefulWidget {
  const VerfiyEmailData({super.key});

  @override
  State<VerfiyEmailData> createState() => _VerfiyEmailDataState();
}

class _VerfiyEmailDataState extends State<VerfiyEmailData> {
  final formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  String emailError = "";
  String passwordError = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 100),
              Text(
                "Verify Email",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 100),
              Form(
                key: formKey,
                child: Column(
                  children: [
                    Container(
                      height: 60,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(color: Colors.grey.shade300, blurRadius: 8),
                        ],
                      ),
                      child: Center(
                        child: TextFormField(
                          controller: emailController,
                          validator: (newValue) {
                            String? error;
                            if (newValue == null || newValue.isEmpty) {
                              error = "please enter email";
                            } else if (!newValue.contains("@")) {
                              error = "please enter valid email";
                            }
                            setState(() {
                              emailError = error ?? "";
                            });
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: "email",
                            disabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (emailError.isNotEmpty)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: EdgeInsets.only(top: 10),
                          child: Text(
                            emailError,
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ),
                    Container(
                      margin: EdgeInsets.only(top: 30),
                      height: 60,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(color: Colors.grey.shade300, blurRadius: 8),
                        ],
                      ),
                      child: Center(
                        child: TextFormField(
                          controller: passwordController,
                          validator: (newValue) {
                            String? error;
                            if (newValue == null || newValue.isEmpty) {
                              error = "please enter password";
                            } else if (newValue.length < 6) {
                              error =
                                  "please enter valid password at least 6 charactars";
                            }
                            setState(() {
                              passwordError = error ?? "";
                            });
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: "password",
                            disabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (passwordError.isNotEmpty)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: EdgeInsets.only(top: 10),
                          child: Text(
                            passwordError,
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ),
                    SizedBox(height: 100),
                    InkWell(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          print("done");
                          _userSignInDataVerify();
                        }
                      },
                      child: Container(
                        height: 60,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.blue,
                        ),
                        child: Center(
                          child: Text(
                            "Click",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _userSignInDataVerify() async {
    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text,
          )
          .then((userSignUpData) async {
            if (await userSignUpData.user!.emailVerified) {
              print("email is verifyed");
            } else {
              print("please verify your email");
              await FirebaseAuth.instance.signOut();
            }
          });
    } catch (e) {
      print("erorrrrrrrrrrrrrrrrrrrrrrrrrr $e");
    } finally {
      print("run sucssefull");
    }
    emailController.clear();
    passwordController.clear();
  }
}
