import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'note_Add_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => NoteAddScreen()),
          );
        },
        child: Container(
          height: 60,
          width: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black,
          ),
          child: Icon(Icons.add, color: Colors.white),
        ),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 100),
              Text(
                "Home Screen",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              GridView.builder(
                scrollDirection: Axis.vertical,
                itemCount: listOfUSerFetchData.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  mainAxisExtent: 250,
                ),
                itemBuilder: (context, index) {
                  return Container(
                    height: 200,
                    width: 200,
                    decoration: BoxDecoration(
                      color: Colors.amber.shade300,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            listOfUSerFetchData[index]["title"],
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            listOfUSerFetchData[index]["description"],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                          Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.edit),
                              ),
                              IconButton(
                                onPressed: () {
                                  _userAddNoteDataDelete(
                                    listOfUSerFetchData[index].id,
                                  );
                                },
                                icon: Icon(Icons.delete),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    _fetchingUserData();
    super.initState();
  }

  List<DocumentSnapshot> listOfUSerFetchData = [];

  Future<void> _fetchingUserData() async {
    try {
      await FirebaseFirestore.instance
          .collection("userNote")
          .snapshots()
          .listen((QuerySnapshot snapShot) {
            listOfUSerFetchData.clear();
            for (var e in snapShot.docs) {
              listOfUSerFetchData.add(e);
              setState(() {});
            }
          });
    } catch (e) {
      print("errrrrrrrrrrrrrrrrrrrrrror $e");
    } finally {
      print("sucssfull");
    }
  }

  _userAddNoteDataDelete(String docId)async{
    try{
      await FirebaseFirestore.instance.collection("userNote").doc(docId).delete();
    }
        catch(e){}
    finally{}
  }
}
