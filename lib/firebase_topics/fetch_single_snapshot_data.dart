import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class FetchSingleSnapshotData extends StatefulWidget {
  const FetchSingleSnapshotData({super.key});

  @override
  State<FetchSingleSnapshotData> createState() =>
      _FetchSingleSnapshotDataState();
}

class _FetchSingleSnapshotDataState extends State<FetchSingleSnapshotData> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 100),
              Text(
                "Single SnapShot Data Fetch",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 100),
              Container(
                height: 200,
                width: double.infinity,
                color: Colors.amber,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Text(name), Text(email), Text(password)],
                ),
              ),
              SizedBox(height: 100),
              InkWell(
                onTap: () {
                  _fetchSingleData();
                },
                child: Container(
                  height: 60,
                  width: double.infinity,
                  color: Colors.blue,
                  child: Center(
                    child: Text(
                      "Click",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String name = "";
  String email = "";
  String password = "";

  Future<void> _fetchSingleData() async {
    try {
      await FirebaseFirestore.instance
          .collection("userSetSignUpData")
          .doc("3Wid6RulTxr2wx8GqgJP")
          .snapshots()
          .listen((DocumentSnapshot snapShot) {
            setState(() {
              name = snapShot["name"];
              email = snapShot["email"];
              password = snapShot["password"];
            });
          });
    } catch (e) {
      print("eroorrrr $e");
    } finally {
      print("succsfull");
    }
  }
}
