
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:parttime/profileedit.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'homedemo.dart';


class userProfile_new1 extends StatefulWidget {
  const userProfile_new1({super.key, required this.title});

  final String title;

  @override
  State<userProfile_new1> createState() => _userProfile_new1State();
}

class _userProfile_new1State extends State<userProfile_new1> {
  String name = 'name';
  String image = 'image';
  String place = 'location';
  String phone = 'phone';
  String email = 'email';

  @override
  void initState() {
    super.initState();
    senddata();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.grey.shade300,
        body: SingleChildScrollView(
          child: Stack(
            children: [
              SizedBox(
                height: 280,
                width: double.infinity,
                child: Image.network(
                  image,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(16.0, 240.0, 16.0, 16.0),
                child: InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => Image.network(image),
                    );
                  },
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16.0),
                            margin: const EdgeInsets.only(top: 16.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(left: 110.0),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            name,
                                          ),
                                          const SizedBox(
                                            height: 40,
                                          )
                                        ],
                                      ),
                                      const Spacer(),
                                      CircleAvatar(
                                        backgroundColor: Colors.blueAccent,
                                        child: IconButton(
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => const editprofile(), // Replace with your edit profile page
                                              ),
                                            );
                                          },
                                          icon: const Icon(
                                            Icons.edit_outlined,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                const Row(
                                  children: [],
                                ),
                              ],
                            ),
                          ),
                          Container(
                            height: 90,
                            width: 90,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.0),
                              image: DecorationImage(
                                image: NetworkImage(image), // Image is loaded from the network
                                fit: BoxFit.cover,
                              ),
                            ),
                            margin: const EdgeInsets.only(left: 20.0),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: Column(
                          children: [
                            const ListTile(
                              title: Text("Profile Information"),
                            ),
                            const Divider(),
                            ListTile(
                              title: const Text('Address'),
                              subtitle: Text((place)),
                              leading: const Icon(Icons.location_city),
                            ),
                            ListTile(
                              title: const Text('Email'),
                              subtitle: Text(email),
                              leading: const Icon(Icons.mail_outline),
                            ),
                            ListTile(
                              title: const Text("Phone"),
                              subtitle: Text(phone),
                              leading: const Icon(Icons.phone),
                            ),
                            const Divider(),
                            // View Post Link
                            ListTile(
                              title: const Text("View Post"),
                              leading: const Icon(Icons.post_add),
                              onTap: () {
                                // Navigator.push(
                                //   context,
                                //   MaterialPageRoute(
                                //     builder: (context) => ViewMyPost(),
                                //   ),
                                // );
                              },
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 60,
                left: 20,
                child: MaterialButton(
                  minWidth: 0.2,
                  elevation: 0.2,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
                  },
                  child: const Icon(Icons.arrow_back_ios_outlined, color: Colors.indigo),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Function to get data from the backend
  void senddata() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    final urls = Uri.parse("$url/and_view_profile");
    try {
      final response = await http.post(urls, body: {
        'lid': lid,
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          setState(() {
            name = jsonDecode(response.body)['name'].toString();
            email = jsonDecode(response.body)['email'].toString();
            place = jsonDecode(response.body)['place'].toString();
            phone = jsonDecode(response.body)['phone'].toString();

            // Get the full URL for the image
            image = sh.getString('imgurl2').toString() + jsonDecode(response.body)['image'].toString();
          });
        } else {
          Fluttertoast.showToast(msg: 'Not Found');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }
}
