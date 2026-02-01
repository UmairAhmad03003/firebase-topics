import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UpdateData extends StatefulWidget {
  const UpdateData({super.key});

  @override
  State<UpdateData> createState() => _UpdateDataState();
}

class _UpdateDataState extends State<UpdateData> {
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
                "Update Data",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 50),
              SizedBox(
                child: ListView.builder(
                  itemCount: listOfFetchData.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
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
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      _userUpdatingData(
                                        listOfFetchData[index].id,
                                      );
                                    },
                                    icon: Icon(Icons.edit),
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

  Future<void> _fetchingUserData() async {
    try {
      await FirebaseFirestore.instance
          .collection("userSignupAddData")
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

  Future<void> _userUpdatingData(String docId) async {
    await FirebaseFirestore.instance
        .collection("userSignupAddData")
        .doc(docId)
        .update({
          "name": "ahmad khan",
          "email": "ahmadkhan@gmail.com",
          "password": "0987654",
        });
  }
}
