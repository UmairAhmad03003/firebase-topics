import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_persnol_app/note_app/signin_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final formKey = GlobalKey<FormState>();

  String nameError = "";
  String emailError = "";
  String passwordError = "";

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SignInScreen()),
            );
          },
          icon: Icon(Icons.arrow_circle_left_outlined),
        ),
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 50),
              Text(
                "SignUp Screen",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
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
                          BoxShadow(color: Colors.grey, blurRadius: 8),
                        ],
                      ),
                      child: Center(
                        child: TextFormField(
                          validator: (newValue) {
                            String? error;
                            if (newValue == null || newValue.isEmpty) {
                              error = "Please Enter Your Name";
                            }
                            setState(() {
                              nameError = error ?? "";
                            });
                            return null;
                          },
                          controller: nameController,
                          decoration: InputDecoration(
                            labelText: "Name",
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            labelStyle: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                            suffixIcon: Icon(Icons.person, color: Colors.grey),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    if (nameError.isNotEmpty)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          nameError,
                          style: TextStyle(color: Colors.red),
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
                          BoxShadow(color: Colors.grey, blurRadius: 8),
                        ],
                      ),
                      child: Center(
                        child: TextFormField(
                          validator: (newValue) {
                            String? error;
                            if (newValue == null || newValue.isEmpty) {
                              error = "Please enter Your Email";
                            } else if (!newValue.contains("@")) {
                              error = "Please Enter Valid Email";
                            }
                            setState(() {
                              emailError = error ?? "";
                            });
                            return null;
                          },
                          controller: emailController,
                          decoration: InputDecoration(
                            labelText: "Email",
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            labelStyle: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                            suffixIcon: Icon(
                              Icons.email_outlined,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    if (emailError.isNotEmpty)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          emailError,
                          style: TextStyle(color: Colors.red),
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
                          BoxShadow(color: Colors.grey, blurRadius: 8),
                        ],
                      ),
                      child: Center(
                        child: TextFormField(
                          validator: (newValue) {
                            String? error;
                            if (newValue == null || newValue.isEmpty) {
                              error = "Please enter Your Password";
                            } else if (newValue.length < 6) {
                              error =
                                  "Please Enter Password At least 6 Charactars";
                            }
                            setState(() {
                              passwordError = error ?? "";
                            });
                            return null;
                          },
                          controller: passwordController,
                          decoration: InputDecoration(
                            labelText: "Password",
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            labelStyle: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                            suffixIcon: Icon(
                              Icons.remove_red_eye_outlined,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    if (passwordError.isNotEmpty)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          passwordError,
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    SizedBox(height: 100),
                    InkWell(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          _userCreateAccountData();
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
                            "Sign In",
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

  _userCreateAccountData() async {
    try {
      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          )
          .then((userAccountData) async{
           await userAccountData.user!.sendEmailVerification();

            _userCreateAccountDataSendInFirestore(
              nameController.text,
              emailController.text,
              passwordController.text,
              userAccountData.user!.uid,
            );

            nameController.clear();
            emailController.clear();
            passwordController.clear();
          });
    } catch (e) {
      print("erorrrrrrrrrrrrrrrrrrrrrrrrr $e");
    } finally {
      print("my work is done");
    }
  }

  _userCreateAccountDataSendInFirestore(
    String name,
    String email,
    String password,
    String uid,
  ) async {
    try {
      if (name.isEmpty || email.isEmpty || password.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Please Enter Your Data"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
      await FirebaseFirestore.instance
          .collection("userSignUpData")
          .doc(uid)
          .set({
            "name": name,
            "email": email,
            "password": password,
            "uid": uid,
            "userSignUpTime": Timestamp.now(),
          }, SetOptions(merge: true));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Your Data is Saved"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      print("errrrrrrrrrrrrrrrrrrrrror database $e");
    } finally {
      print("my data base work is done");
    }
  }
}
