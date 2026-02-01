import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class GetData extends StatefulWidget {
  const GetData({super.key});

  @override
  State<GetData> createState() => _GetDataState();
}

class _GetDataState extends State<GetData> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 200),
            Center(
              child: Container(
                height: 300,
                width: 350,
                color: Colors.amberAccent,
              ),
            ),
            SizedBox(height: 60),
            Center(
              child: ElevatedButton(onPressed: () {}, child: Text("Get Data")),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> getUserData() async {
    await FirebaseFirestore.instance.collection("userSetSignUpData").doc(
        "20qIunFkBO2Om019FCtK").get();
  }
}
