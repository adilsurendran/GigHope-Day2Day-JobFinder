//
//
// import 'package:flutter/material.dart';
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:parttime/addvaccancyLong.dart';
// import 'package:parttime/addvaccancyShort.dart';
// import 'package:parttime/seeker/HomeSeeker.dart';
//
//
//
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'dart:convert';
//
//
//
//
// class Seeker_profile extends StatefulWidget {
//   const Seeker_profile({super.key, required this.title});
//
//
//   final String title;
//
//   @override
//   State<Seeker_profile> createState() => _Seeker_profileState();
// }
// class _Seeker_profileState extends State<Seeker_profile> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     senddata();
//   }
//
//
//
//
//
//   String name='name';
//   String phone='phone';
//   String email='email';
//   String place='place';
//   String photo='photo';
//
//
//
//
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async{
//         Navigator.push(context, MaterialPageRoute(builder: (context) =>SeekerHomeone (),));
//
//         return false;
//
//       },
//       child: Scaffold(
//         backgroundColor: Colors.grey.shade300,
//         body:
//         SingleChildScrollView(
//           child: Stack(
//             children: [
//               SizedBox(
//                 height: 280,
//                 width: double.infinity,
//                 child: Image.network(
//                   photo,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               Container(
//                 margin: EdgeInsets.fromLTRB(16.0, 240.0, 16.0, 16.0),
//                 child: InkWell(
//                   onTap: (){
//                     showDialog(context: context, builder: (context) => Image.network(photo),);
//                   },
//                   child: Column(
//                     children: [
//                       Stack(
//                         children: [
//                           Container(
//                             padding: EdgeInsets.all(16.0),
//                             margin: EdgeInsets.only(top: 16.0),
//                             decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(20.0)),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Container(
//                                     margin: const EdgeInsets.only(left: 110.0),
//                                     child: Row(
//                                       // mainAxisAlignment: MainAxisAlignment.start,
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         Column(
//                                           crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                           mainAxisAlignment:
//                                           MainAxisAlignment.start,
//                                           children: [
//                                             Text(
//                                               name,
//                                               style: Theme.of(context)
//                                                   .textTheme
//                                                   .headline6,
//                                             ),
//                                             // Text(
//                                             //   '$email',
//                                             //   style: Theme.of(context)
//                                             //       .textTheme
//                                             //       .bodyText1,
//                                             // ),
//                                             SizedBox(
//                                               height: 40,
//                                             )
//                                           ],
//                                         ),
//                                         Spacer(),
//                                         // CircleAvatar(
//                                         //   backgroundColor: Colors.blueAccent,
//                                         //   child: IconButton(
//                                         //       onPressed: () {
//                                         //         // Navigator.push(context, MaterialPageRoute(builder: (context) => edit_profile(title: '',),));
//                                         //       },
//                                         //       icon: Icon(
//                                         //         Icons.edit_outlined,
//                                         //         color: Colors.white,
//                                         //         size: 18,
//                                         //       )
//                                         //   ),
//                                         // )
//                                       ],
//                                     )),
//                                 // SizedBox(height: 10.0),
//                                 Row(
//                                   children: [
//
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Container(
//                             height: 90,
//                             width: 90,
//                             decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(20.0),
//                                 image:  DecorationImage(
//                                     image: NetworkImage(
//                                         photo),
//                                     fit: BoxFit.cover)),
//                             margin: EdgeInsets.only(left: 20.0),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 20.0),
//                       Container(
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(20.0),
//                         ),
//                         child: Column(
//                           children:  [
//                             ListTile(
//                               title: Text("Profile Information"),
//                             ),
//                             Divider(),
//
//                             ListTile(
//                               title: Text('Adress'),
//                               subtitle: Text( ' ${place}    '),
//                               leading: Icon(Icons.location_city),
//                             ),
//
//
//
//
//                             ListTile(
//                               title: Text('Email'),
//                               subtitle: Text(email),
//                               leading: Icon(Icons.mail_outline),
//                             ),
//                             ListTile(
//                               title: Text("Phone"),
//                               subtitle: Text(phone),
//                               leading: Icon(Icons.phone),
//                             ),
//
//
//
//
//
//
//                             SizedBox(
//                               height: 10,
//                             ),
//
//
//                           ],
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 60,
//                 left: 20,
//                 child: MaterialButton(
//                   minWidth: 0.2,
//                   elevation: 0.2,
//                   color: Colors.white,
//                   child: const Icon(Icons.arrow_back_ios_outlined,
//                       color: Colors.indigo),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(30.0),
//                   ),
//                   onPressed: () {
//
//                     Navigator.push(context, MaterialPageRoute(builder: (context) =>SeekerHomeone (),));
//
//
//
//                   },
//                 ),
//               ),
//
//             ],
//
//           ),
//
//         ),
//         bottomNavigationBar: BottomNavigationBar(
//           backgroundColor: Colors.black, // Set the background color to black
//           selectedItemColor: Colors.white, // White for selected item
//           unselectedItemColor: Colors.white70, // Dimmed white for unselected items
//           type: BottomNavigationBarType.fixed, // Ensures background color is consistent
//           currentIndex: _currentIndex,
//           onTap: (int index) {
//             setState(() {
//               _currentIndex = index;
//             });
//
//             // Navigate to Seeker_profile when "Profile" is tapped
//             if (index == 3) {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => Seeker_profile(title: '',)),
//               );
//             }
//           },
//           items: [
//             BottomNavigationBarItem(
//               icon: Icon(Icons.home),
//               label: 'Home',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.notifications),
//               label: 'Notifications',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.account_balance_wallet),
//               label: 'Wallet',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.person),
//               label: 'Profile',
//             ),
//           ],
//         ),
//
//       ),
//     );
//   }
//
//
//
//
//
//   void senddata()async{
//
//
//
//     SharedPreferences sh=await SharedPreferences.getInstance();
//     String url=sh.getString('url').toString();
//     String lid=sh.getString('lid').toString();
//     final urls=Uri.parse(url+"/seeker_view_profile");
//     try{
//       final response=await http.post(urls,body:{
//         'lid':lid,
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status=='ok') {
//
//
//
//
//
//
//           setState(() {
//             email=jsonDecode(response.body)['email'].toString();
//             name=jsonDecode(response.body)['name'].toString();
//             phone=jsonDecode(response.body)['phone'].toString();
//             place=jsonDecode(response.body)['place'].toString();
//
//
//
//             photo=sh.getString('imgurl2').toString()+jsonDecode(response.body)['photo'];
//
//
//
//
//
//
//
//           });
//
//         }else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       }
//       else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     }
//     catch (e){
//       Fluttertoast.showToast(msg: e.toString());
//     }
//
//   }
//
// }
//
// class _currentIndex {
// }


//
// import 'package:flutter/material.dart';
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:parttime/addvaccancyLong.dart';
// import 'package:parttime/addvaccancyShort.dart';
// import 'package:parttime/seeker/HomeSeeker.dart';
// import 'package:parttime/seeker/wallet_new.dart';
//
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'ViewAcceptedJobs.dart';
//
// class Seeker_profile extends StatefulWidget {
//   const Seeker_profile({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<Seeker_profile> createState() => _Seeker_profileState();
// }
//
// class _Seeker_profileState extends State<Seeker_profile> {
//   int _currentIndex = 0; // Added _currentIndex variable
//
//   @override
//   void initState() {
//     super.initState();
//     senddata();
//   }
//
//   String name = 'name';
//   String phone = 'phone';
//   String email = 'email';
//   String place = 'place';
//   String photo = 'photo';
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => SeekerHomeone(),
//           ),
//         );
//         return false;
//       },
//       child: Scaffold(
//         backgroundColor: Colors.grey.shade300,
//         body: SingleChildScrollView(
//           child: Stack(
//             children: [
//               SizedBox(
//                 height: 280,
//                 width: double.infinity,
//                 child: Image.network(
//                   photo,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               Container(
//                 margin: EdgeInsets.fromLTRB(16.0, 240.0, 16.0, 16.0),
//                 child: InkWell(
//                   onTap: () {
//                     showDialog(
//                       context: context,
//                       builder: (context) => Image.network(photo),
//                     );
//                   },
//                   child: Column(
//                     children: [
//                       Stack(
//                         children: [
//                           Container(
//                             padding: EdgeInsets.all(16.0),
//                             margin: EdgeInsets.only(top: 16.0),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(20.0),
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Container(
//                                   margin: const EdgeInsets.only(left: 110.0),
//                                   child: Row(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         mainAxisAlignment: MainAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             name,
//                                             style: Theme.of(context)
//                                                 .textTheme
//                                                 .headline6,
//                                           ),
//                                           SizedBox(
//                                             height: 40,
//                                           ),
//                                         ],
//                                       ),
//                                       Spacer(),
//                                     ],
//                                   ),
//                                 ),
//                                 Row(
//                                   children: [],
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Container(
//                             height: 90,
//                             width: 90,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(20.0),
//                               image: DecorationImage(
//                                 image: NetworkImage(photo),
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                             margin: EdgeInsets.only(left: 20.0),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 20.0),
//                       Container(
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(20.0),
//                         ),
//                         child: Column(
//                           children: [
//                             ListTile(
//                               title: Text("Profile Information"),
//                             ),
//                             Divider(),
//                             ListTile(
//                               title: Text('Address'),
//                               subtitle: Text('${place}'),
//                               leading: Icon(Icons.location_city),
//                             ),
//                             ListTile(
//                               title: Text('Email'),
//                               subtitle: Text(email),
//                               leading: Icon(Icons.mail_outline),
//                             ),
//                             ListTile(
//                               title: Text("Phone"),
//                               subtitle: Text(phone),
//                               leading: Icon(Icons.phone),
//                             ),
//                             SizedBox(
//                               height: 10,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 60,
//                 left: 20,
//                 child: MaterialButton(
//                   minWidth: 0.2,
//                   elevation: 0.2,
//                   color: Colors.white,
//                   child: const Icon(
//                     Icons.arrow_back_ios_outlined,
//                     color: Colors.indigo,
//                   ),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(30.0),
//                   ),
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => SeekerHomeone()),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//         bottomNavigationBar: BottomNavigationBar(
//           backgroundColor: Colors.white, // Set background color
//           selectedItemColor: Colors.blue, // Blue for selected item
//           unselectedItemColor: Colors.blue[100], // Dimmed blue for unselected items
//           type: BottomNavigationBarType.fixed, // Ensures background color is consistent
//           currentIndex: _currentIndex,
//           onTap: (int index) {
//             setState(() {
//               _currentIndex = index;
//             });
//
//             // Navigate based on the selected index with replacement
//             if (index == 0) {
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (context) => SeekerHomeone()),
//               );
//             } else if (index == 1) {
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (context) => SeekerviewacceptedShort()),
//               );
//             } else if (index == 2) {
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (context) => WalletPageNew()),
//               );
//             } else if (index == 3) {
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (context) => Seeker_profile(title: '')),
//               );
//             }
//           },
//           items: [
//             BottomNavigationBarItem(
//               icon: Icon(Icons.home),
//               label: 'Home',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.notifications),
//               label: 'Notifications',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.account_balance_wallet),
//               label: 'Wallet',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.person),
//               label: 'Profile',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   void senddata() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String lid = sh.getString('lid').toString();
//     final urls = Uri.parse(url + "/seeker_view_profile");
//     try {
//       final response = await http.post(urls, body: {
//         'lid': lid,
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           setState(() {
//             email = jsonDecode(response.body)['email'].toString();
//             name = jsonDecode(response.body)['name'].toString();
//             phone = jsonDecode(response.body)['phone'].toString();
//             place = jsonDecode(response.body)['place'].toString();
//             photo = sh.getString('imgurl2').toString() +
//                 jsonDecode(response.body)['photo'];
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
// }


import 'package:flutter/material.dart';
import 'dart:convert';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:parttime/seeker/HomeSeeker.dart';
import 'package:parttime/seeker/wallet_new.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'ViewAcceptedJobs.dart';

class Seeker_profile extends StatefulWidget {
  const Seeker_profile({super.key, required this.title});

  final String title;

  @override
  State<Seeker_profile> createState() => _Seeker_profileState();
}

class _Seeker_profileState extends State<Seeker_profile> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    senddata();
  }

  String name = 'Name';
  String phone = 'Phone';
  String email = 'Email';
  String place = 'Place';
  String photo = 'https://via.placeholder.com/150';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Stack(
        children: [
          // Gradient Background
          Container(
            height: 220,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue, Colors.indigo],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          // Profile Content
          Column(
            children: [
              const SizedBox(height: 60),
              // Profile Picture
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 55,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: NetworkImage(photo),
                      ),
                    ),
                    // Positioned(
                    //   bottom: 0,
                    //   right: 0,
                    //   child: CircleAvatar(
                    //     backgroundColor: Colors.white,
                    //     // child: Icon(Icons.edit, color: Colors.blue),
                    //   ),
                    // ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              // Name
              Text(
                name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              // Place

              const SizedBox(height: 20),
              // Profile Details
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildInfoTile(Icons.mail_outline, "Email", email),
                      _buildInfoTile(Icons.phone, "Phone", phone),
                      _buildInfoTile(Icons.location_city, "Address", place),
                    ],
                  ),
                ),
              ),
            ],
          ),
          // Back Button
          Positioned(
            top: 50,
            left: 20,
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SeekerHomeone()),
                );
              },
            ),
          ),
        ],
      ),
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.blue[100],
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (int index) {
          setState(() {
            _currentIndex = index;
          });

          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const SeekerHomeone()),
            );
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const SeekerviewacceptedShort()),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const WalletPageNew()),
            );
          } else if (index == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const Seeker_profile(title: '')),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Wallet',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String title, String value) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.blue),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(value),
        ),
        const Divider(),
      ],
    );
  }

  void senddata() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    final urls = Uri.parse("$url/seeker_view_profile");
    try {
      final response = await http.post(urls, body: {'lid': lid});
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          setState(() {
            email = jsonDecode(response.body)['email'].toString();
            name = jsonDecode(response.body)['name'].toString();
            phone = jsonDecode(response.body)['phone'].toString();
            place = jsonDecode(response.body)['place'].toString();
            photo = sh.getString('imgurl2').toString() + jsonDecode(response.body)['photo'];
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
