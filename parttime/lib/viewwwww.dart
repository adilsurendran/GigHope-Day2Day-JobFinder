//
//
// import 'package:flutter/material.dart';
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:parttime/addvaccancyLong.dart';
// import 'package:parttime/addvaccancyShort.dart';
//
//
//
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'dart:convert';
//
// import 'homedemo.dart';
//
//
//
// class viewmyprofile extends StatefulWidget {
//   const viewmyprofile({super.key, required this.title});
//
//
//   final String title;
//
//   @override
//   State<viewmyprofile> createState() => _viewmyprofileState();
// }
// class _viewmyprofileState extends State<viewmyprofile> {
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
//   String post='pin';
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
//         Navigator.push(context, MaterialPageRoute(builder: (context) =>HomePage (),));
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
//                               subtitle: Text( ' ${place} \n ${post}   '),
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
//                     Navigator.push(context, MaterialPageRoute(builder: (context) =>HomePage (),));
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
//         bottomNavigationBar: BottomAppBar(
//           shape: CircularNotchedRectangle(),
//           color: Colors.white,
//           elevation: 10,
//           child: Container(
//             height: 70,
//             padding: EdgeInsets.symmetric(horizontal: 20),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 // Home Button
//                 IconButton(
//                   icon: Icon(Icons.home, color: Colors.orange, size: 30),
//                   onPressed: () {
//                     Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
//                   },
//                 ),
//
//                 // Center Floating Action Button
//                 SizedBox(width: 50), // Space for floating button
//
//                 // Profile Button
//                 IconButton(
//                   icon: Icon(Icons.person_outline, color: Colors.orange, size: 30),
//                   onPressed: () {
//                     Navigator.push(context, MaterialPageRoute(builder: (context) => viewmyprofile(title: '',)));
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//
// // Floating Action Button
//         floatingActionButton: FloatingActionButton(
//           onPressed: () {
//             showDialog(
//               context: context,
//               builder: (BuildContext context) {
//                 return AlertDialog(
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                   title: Text(
//                     'Choose Short/Long-term',
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   content: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       ListTile(
//                         leading: Icon(Icons.work, color: Colors.orange),
//                         title: Text('Short-term'),
//                         onTap: () {
//                           Navigator.push(context, MaterialPageRoute(builder: (context) => Add_Vaccancy_Short()));
//                         },
//                       ),
//                       Divider(),
//                       ListTile(
//                         leading: Icon(Icons.work_history, color: Colors.orange),
//                         title: Text('Long-term'),
//                         onTap: () {
//                           Navigator.push(context, MaterialPageRoute(builder: (context) => Add_Vaccancy_Long()));
//                         },
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             );
//           },
//           backgroundColor: Colors.orange,
//           elevation: 10,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
//           child: Icon(Icons.add, size: 32, color: Colors.white),
//         ),
//         floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//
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
//     final urls=Uri.parse(url+"/user_view_profile");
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
//             post=jsonDecode(response.body)['pin'].toString();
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







import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'homedemo.dart';
import 'addvaccancyLong.dart';
import 'addvaccancyShort.dart';

class viewmyprofile extends StatefulWidget {
  const viewmyprofile({super.key, required this.title});
  final String title;

  @override
  State<viewmyprofile> createState() => _viewmyprofileState();
}

class _viewmyprofileState extends State<viewmyprofile> {
  String name = 'Loading...';
  String phone = 'Loading...';
  String email = 'Loading...';
  String place = 'Loading...';
  String photo = '';
  String post = 'Loading...';

  @override
  void initState() {
    super.initState();
    senddata();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        title: const Text("My Profile"),
        centerTitle: true,
        backgroundColor: Colors.orange,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        titleTextStyle: const TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Image
            CircleAvatar(
              radius: 55,
              backgroundColor: Colors.grey.shade300,
              backgroundImage: photo.isNotEmpty ? NetworkImage(photo) : null,
              child: photo.isEmpty ? const Icon(Icons.person, size: 50, color: Colors.grey) : null,
            ),
            const SizedBox(height: 16),

            // Profile Fields
            _buildInfoCard("Name", name),
            _buildInfoCard("Email", email),
            _buildInfoCard("Phone", phone),
            _buildInfoCard("Address", "$place, $post"),
          ],
        ),
      ),

      // Floating Action Button for adding vacancy
      floatingActionButton: FloatingActionButton(
        onPressed: _showVacancyDialog,
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add, size: 32, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // Bottom Navigation
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        color: Colors.white,
        elevation: 10,
        child: Container(
          height: 70,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Home Button
              IconButton(
                icon: const Icon(Icons.home, color: Colors.orange, size: 30),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
                },
              ),

              // Center Floating Action Button
              const SizedBox(width: 50), // Space for floating button

              // Profile Button
              IconButton(
                icon: const Icon(Icons.person_outline, color: Colors.orange, size: 30),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const viewmyprofile(title: '',)));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Profile Info Card Widget
  Widget _buildInfoCard(String title, String value) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value, style: const TextStyle(color: Colors.black87)),
      ),
    );
  }

  // Vacancy Selection Dialog
  void _showVacancyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Choose Short/Long-term',
            style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.work, color: Colors.blueAccent),
              title: const Text('Short-term'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Add_Vaccancy_Short()),
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.work_history, color: Colors.blueAccent),
              title: const Text('Long-term'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Add_Vaccancy_Long()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fetch User Profile Data
  void senddata() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    final urls = Uri.parse("$url/user_view_profile");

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
            post = jsonDecode(response.body)['pin'].toString();
            photo = sh.getString('imgurl2').toString() +
                jsonDecode(response.body)['photo'];
          });
        } else {
          Fluttertoast.showToast(msg: 'Profile Not Found');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }
}
