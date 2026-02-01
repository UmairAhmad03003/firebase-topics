import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class FetchMultiSnapshotData extends StatefulWidget {
  const FetchMultiSnapshotData({super.key});

  @override
  State<FetchMultiSnapshotData> createState() => _FetchMultiSnapshotDataState();
}

class _FetchMultiSnapshotDataState extends State<FetchMultiSnapshotData> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 100),
              Text(
                "Fetch Multiple Data ",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 100),
              SizedBox(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: listOfFetchData.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 100,
                        width: double.infinity,
                        color: Colors.amber,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(listOfFetchData[index]["name"]),
                            Text(listOfFetchData[index]["email"]),
                            Text(listOfFetchData[index]["password"]),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              // SizedBox(height: 100),
              // InkWell(
              //   onTap: () {
              //     _fetchMultipleData();
              //   },
              //   child: Container(
              //     height: 60,
              //     width: double.infinity,
              //     color: Colors.blue,
              //     child: Center(
              //       child: Text(
              //         "Click",
              //         style: TextStyle(
              //           fontSize: 20,
              //           fontWeight: FontWeight.bold,
              //         ),
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  List<DocumentSnapshot> listOfFetchData = [];

  @override
  void initState() {
    _fetchMultipleData();
    super.initState();
  }

  Future<void> _fetchMultipleData() async {
    try {
      await FirebaseFirestore.instance
          .collection("userSetSignUpData")
          .snapshots()
          .listen((QuerySnapshot snapShot) {
            listOfFetchData.clear();
            for (var e in snapShot.docs) {
              listOfFetchData.add(e);
              setState(() {});
            }
          });
    } catch (e) {
    } finally {}
  }
}
