import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class DeletingData extends StatefulWidget {
  const DeletingData({super.key});

  @override
  State<DeletingData> createState() => _DeletingDataState();
}

class _DeletingDataState extends State<DeletingData> {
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
                "Remove Data",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 60),
              SizedBox(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: listOfFetchData.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.amber,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(listOfFetchData[index]["name"]),
                                  Text(listOfFetchData[index]["email"]),
                                  Text(listOfFetchData[index]["password"]),
                                ],
                              ),
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      _deletingUserData(listOfFetchData[index]["docId"]);
                                    },
                                    icon: Icon(Icons.delete),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<DocumentSnapshot> listOfFetchData = [];

  @override
  void initState() {
    _fetchingUserData();
    super.initState();
  }

  // data fetching method.....
  Future<void> _fetchingUserData() async {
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
      print("erorrrrrr $e");
    } finally {
      print("sucssful");
    }
  }

  // data removing method....
  _deletingUserData(String docId) async {
    try {
      await FirebaseFirestore.instance
          .collection("userSetSignUpData")
          .doc(docId)
          .delete();
    } catch (e) {
      print("error $e");
    } finally {
      print("succfull run");
    }
  }
}
