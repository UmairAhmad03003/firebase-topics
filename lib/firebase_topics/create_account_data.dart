import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class CreateAccountData extends StatefulWidget {
  const CreateAccountData({super.key});

  @override
  State<CreateAccountData> createState() => _CreateAccountDataState();
}

class _CreateAccountDataState extends State<CreateAccountData> {
  final formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  String nameError = "";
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
                "Create Account",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 60),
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
                          controller: nameController,
                          validator: (newValue) {
                            String? error;
                            if (newValue == null || newValue.isEmpty) {
                              error = "enter your name";
                            }
                            setState(() {
                              nameError = error ?? "";
                            });
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: "name",
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            disabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (nameError.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            nameError,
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
                          controller: emailController,
                          validator: (newValue) {
                            String? error;
                            if (newValue == null || newValue.isEmpty) {
                              error = "enter your email";
                            } else if (!newValue.contains("@")) {
                              error = " enter valid email";
                            }
                            setState(() {
                              emailError = error ?? "";
                            });
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: "email",
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            disabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (emailError.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Align(
                          alignment: Alignment.centerLeft,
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
                              error = "enter your password";
                            } else if (newValue.length < 6) {
                              error = " enter password at least 6 charactars";
                            }
                            setState(() {
                              passwordError = error ?? "";
                            });
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: "password",
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            disabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (passwordError.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Align(
                          alignment: Alignment.centerLeft,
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
                          print("object");
                        }
                        _userCreateAccountData();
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

  _userCreateAccountData() async {
    try {
      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text,
          )
          .then((currentValue) async {
           await FirebaseAuth.instance.currentUser!.sendEmailVerification();

            await _userSignUpSendData(
              nameController.text,
              emailController.text,
              currentValue.user!.uid,
            );
            nameController.clear();
            emailController.clear();
            passwordController.clear();
          });
    } catch (e) {
      print("errrrrrrrrrrrrrrrrrrrrrrror $e");
    } finally {
      print("succesfull");
    }
  }

  _userSignUpSendData(
    String name,
    String email,
    String uid,

  ) async {
    try {
      if (name.isEmpty || email.isEmpty || uid.isEmpty ) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Please enter your  required data"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
      await FirebaseFirestore.instance
          .collection("createAccontData")
          .doc(uid)
          .set({
            "name": name,
            "email": email,
            "uid": uid,
            "userSignupTime": Timestamp.now(),
          });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("saved Data"), backgroundColor: Colors.green),
      );
    } catch (e) {
      print("erorrrrrrrrrrrrrrrrrrrrrrrrr $e");
    } finally {
      print("sucesssful");
    }
  }
}
