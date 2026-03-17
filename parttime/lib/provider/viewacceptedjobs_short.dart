// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:flutter/material.dart';
// import 'package:parttime/homedemo.dart'; // Ensure this import is correct for your HomePage
// import 'package:parttime/edit_jobpost.dart'; // Ensure this import is correct for your EditJobPage
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ViewAcceptedShort extends StatefulWidget {
//   const ViewAcceptedShort({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<ViewAcceptedShort> createState() => _ViewAcceptedShort();
// }
//
// class _ViewAcceptedShort extends State<ViewAcceptedShort> {
//   String? _selectedOption;
//
//   List<String> sid_ = <String>[];
//   List<String> jobtimefrom_ = <String>[];
//   List<String> jobtimeto_ = <String>[];
//   List<String> salary_ = <String>[];
//   List<String> seeker_name_ = <String>[];
//   List<String> photo_ = <String>[];
//   List<String> datefrom_ = <String>[];
//   List<String> dateto_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> age_ = <String>[];
//
//   Future<void> view_college() async {
//     List<String> sid = <String>[];
//     List<String> jobtimefrom = <String>[];
//     List<String> jobtimeto = <String>[];
//     List<String> salary = <String>[];
//     List<String> seeker_name = <String>[];
//     List<String> photo = <String>[];
//     List<String> datefrom = <String>[];
//     List<String> dateto = <String>[];
//     List<String> date = <String>[];
//     List<String> age = <String>[];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url").toString();
//       String lid = pref.getString("lid").toString();
//
//       String url = ip + "/view_accepted_short";
//       var data = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsondata = json.decode(data.body);
//       var arr = jsondata["data"];
//
//       for (int i = 0; i < arr.length; i++) {
//         sid.add(arr[i]['id'].toString());
//         age.add(arr[i]['age'].toString());
//         jobtimefrom.add(arr[i]['jobtimefrom'].toString());
//         jobtimeto.add(arr[i]['jobtimeto'].toString());
//         salary.add(arr[i]['salary'].toString());
//         seeker_name.add(arr[i]['seeker_name'].toString());
//         date.add(arr[i]['date'].toString());
//         photo.add(arr[i]['photo'].toString());
//         datefrom.add(arr[i]['datefrom'].toString());
//         dateto.add(arr[i]['dateto'].toString());
//       }
//
//       setState(() {
//         sid_ = sid;
//         jobtimefrom_ = jobtimefrom;
//         jobtimeto_ = jobtimeto;
//         date_ = date;
//         salary_ = salary;
//         seeker_name_ = seeker_name;
//         photo_ = photo;
//         datefrom_ = datefrom;
//         dateto_ = dateto;
//         age_ = age;
//       });
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//     }
//   }
//
//   // Function to show confirmation dialog for deleting a job
//   // void showDeleteConfirmationDialog(BuildContext context, int index) {
//   //   showDialog(
//   //     context: context,
//   //     barrierDismissible: false, // Prevents closing the dialog by tapping outside
//   //     builder: (BuildContext context) {
//   //       return AlertDialog(
//   //         title: Text('Are you sure?'),
//   //         content: Text('Do you really want to delete this job post?'),
//   //         actions: [
//   //           TextButton(
//   //             onPressed: () {
//   //               Navigator.of(context).pop(); // Close the dialog if Cancel is pressed
//   //             },
//   //             child: Text('Cancel'),
//   //           ),
//   //           TextButton(
//   //             onPressed: () async {
//   //               // Perform the delete action
//   //               await deleteJobPost(index);
//   //               Navigator.of(context).pop(); // Close the dialog
//   //             },
//   //             child: Text('Delete'),
//   //           ),
//   //         ],
//   //       );
//   //     },
//   //   );
//   // }
//
//   // Function to delete the job post
//   // Future<void> deleteJobPost(int index) async {
//   //   SharedPreferences sh = await SharedPreferences.getInstance();
//   //   String url = sh.getString('url') ?? '';
//   //   final urls = Uri.parse(url + "/delete_jobpost");
//   //
//   //   try {
//   //     final response = await http.post(urls, body: {
//   //       'id': sid_[index],
//   //     });
//   //
//   //     if (response.statusCode == 200) {
//   //       String status = jsonDecode(response.body)['status'];
//   //       if (status == 'ok') {
//   //         Fluttertoast.showToast(msg: 'Job post deleted successfully!');
//   //         Navigator.pushReplacement(
//   //           context,
//   //           MaterialPageRoute(builder: (context) => HomePage()),
//   //         );
//   //       } else {
//   //         Fluttertoast.showToast(msg: 'Failed to delete job post.');
//   //       }
//   //     } else {
//   //       Fluttertoast.showToast(msg: 'Error: Unable to delete job.');
//   //     }
//   //   } catch (e) {
//   //     Fluttertoast.showToast(msg: 'Error: $e');
//   //   }
//   // }
//
//   // void navigateToEditPage(int index) {
//   //   Navigator.push(
//   //     context,
//   //     MaterialPageRoute(
//   //       builder: (context) => EditJobPage(
//   //         jobId: sid_[index],
//   //         jobDescription: age_[index],
//   //         fromDate: datefrom_[index],
//   //         toDate: dateto_[index],
//   //         status: date_[index],
//   //         salary: salary_[index],
//   //         latitude: seeker_name_[index],
//   //         longitude: photo_[index],
//   //         timeFrom: jobtimefrom_[index],
//   //         timeTo: jobtimeto_[index],
//   //       ),
//   //     ),
//   //   );
//   // }
//
//   @override
//   void initState() {
//     super.initState();
//     view_college();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Accepted jobs", style: TextStyle(color: Colors.white)),
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.teal, Colors.white],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.work_history_outlined, color: Colors.black),
//             onPressed: () {
//               // Navigator.push(
//               //   context,
//               //   MaterialPageRoute(builder: (context) => NewPostPage()),
//               // );
//             },
//           ),
//         ],
//       ),
//
//       body: WillPopScope(
//         child: ListView.builder(
//
//           physics: BouncingScrollPhysics(),
//           itemCount: sid_.length,
//           itemBuilder: (BuildContext context, int index) {
//             return ListTile(
//               onLongPress: () {
//                 print("Long press on index $index");
//               },
//               title: Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child: Column(
//                   children: [
//                     Container(
//                       width: MediaQuery.of(context).size.width,
//                       child: Card(
//                         clipBehavior: Clip.antiAliasWithSaveLayer,
//                         child: Column(
//                           children: [
//
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "From Date: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(datefrom_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "To Date: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(dateto_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Date: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(date_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Age: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 // Flexible to ensure job description text doesn't overflow
//                                 Flexible(
//                                   flex: 3,
//                                   child: Text(
//                                     age_[index],
//                                     maxLines: 3, // Limit the number of lines to avoid overflow
//                                     overflow: TextOverflow.ellipsis, // Truncate if too long
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Salary: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(salary_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Name: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(seeker_name_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Photo: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(photo_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Time from: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(jobtimefrom_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Time to: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(jobtimeto_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 // ElevatedButton(
//                                 //   onPressed: () => navigateToEditPage(index),
//                                 //   child: Text('Edit'),
//                                 // ),
//                                 // SizedBox(width: 10),
//                                 // ElevatedButton(
//                                 //   onPressed: () => showDeleteConfirmationDialog(context, index),
//                                 //   child: Text('Delete'),
//                                 // ),
//                               ],
//                             ),
//                           ],
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10.0),
//                         ),
//                         elevation: 5,
//                         margin: EdgeInsets.all(10),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//         onWillPop: () async {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => HomePage()),
//           );
//           return true;
//         },
//       ),
//     );
//   }
// }




import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';
import 'package:parttime/homedemo.dart';
import 'package:parttime/provider/payment.dart';
import 'package:parttime/provider/sent_complaint.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'feedback_short.dart';

class ViewAcceptedShort extends StatefulWidget {
  const ViewAcceptedShort({super.key, required this.title});

  final String title;

  @override
  State<ViewAcceptedShort> createState() => _ViewAcceptedShort();
}


Widget _buildActionButton(IconData icon, String text, Color color, VoidCallback onPressed) {
  return ElevatedButton.icon(
    onPressed: onPressed,
    icon: Icon(icon, size: 18),
    label: Text(text),
    style: ElevatedButton.styleFrom(
      backgroundColor: color,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );
}

// Function to create row with icon and text
Widget _buildInfoRow(IconData icon, String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Icon(icon, color: Colors.blue.shade900, size: 20),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ),
      ],
    ),
  );
}


class _ViewAcceptedShort extends State<ViewAcceptedShort> {
  List<String> sid_ = <String>[];
  List<String> vid_ = <String>[];
  List<String> jobtimefrom_ = <String>[];
  List<String> jobtimeto_ = <String>[];
  List<String> salary_ = <String>[];
  List<String> seeker_name_ = <String>[];
  List<String> photo_ = <String>[];
  List<String> datefrom_ = <String>[];
  List<String> dateto_ = <String>[];
  List<String> date_ = <String>[];
  List<String> age_ = <String>[];
  List<String> status_ = <String>[];

  Future<void> view_college() async {
    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();
      String url = "$ip/view_accepted_short";
      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);
      var arr = jsondata["data"];

      setState(() {
        sid_ = arr.map<String>((item) => item['id'].toString()).toList();
        vid_ = arr.map<String>((item) => item['vid'].toString()).toList();
        age_ = arr.map<String>((item) => item['age'].toString()).toList();
        jobtimefrom_ = arr.map<String>((item) => item['jobtimefrom'].toString()).toList();
        jobtimeto_ = arr.map<String>((item) => item['jobtimeto'].toString()).toList();
        salary_ = arr.map<String>((item) => item['salary'].toString()).toList();
        seeker_name_ = arr.map<String>((item) => item['seeker_name'].toString()).toList();
        photo_ = arr.map<String>((item) => item['photo'].toString()).toList();
        datefrom_ = arr.map<String>((item) => item['datefrom'].toString()).toList();
        dateto_ = arr.map<String>((item) => item['dateto'].toString()).toList();
        date_ = arr.map<String>((item) => item['date'].toString()).toList();
        status_ = arr.map<String>((item) => item['status1'].toString()).toList();
      });
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    view_college();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Accepted Jobs", style: TextStyle(color: Colors.white)),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange, Colors.orangeAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: sid_.length,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        itemBuilder: (BuildContext context, int index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
            elevation: 5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: const LinearGradient(
                  colors: [Colors.white, Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Image at the top
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      photo_[index],
                      height: 120,
                      width: 120,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const Center(child: CircularProgressIndicator());
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.broken_image, size: 100, color: Colors.red);
                      },
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Text Information
                  _buildInfoRow(Icons.calendar_today, "From Date:", datefrom_[index]),
                  _buildInfoRow(Icons.calendar_today_outlined, "To Date:", dateto_[index]),
                  _buildInfoRow(Icons.date_range, "Date:", date_[index]),
                  _buildInfoRow(Icons.person, "Age:", age_[index]),
                  _buildInfoRow(Icons.monetization_on, "Salary:", salary_[index]),
                  _buildInfoRow(Icons.account_circle, "Name:", seeker_name_[index]),
                  _buildInfoRow(Icons.access_time, "From Time:", jobtimefrom_[index]),
                  _buildInfoRow(Icons.access_time_filled, "To Time:", jobtimeto_[index]),
                  _buildInfoRow(Icons.info, "Status:", status_[index]),

                  const SizedBox(height: 16),

                  // Feedback & Complaint buttons in the same row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildActionButton(Icons.feedback, "Feedback", Colors.blue, () async {
                        SharedPreferences sh = await SharedPreferences.getInstance();
                        sh.setString('sid', sid_[index].toString());
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const NewFeedbackPage()),
                        );
                      }),

                      _buildActionButton(Icons.report, "Complaint", Colors.red, () async {
                        SharedPreferences sh = await SharedPreferences.getInstance();
                        sh.setString('sid', sid_[index].toString());
                        sh.setString('request_id', vid_[index].toString());
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const provider_complaint()),
                        );
                      }),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Payment button (only if status is completed)
                  if (status_[index] == "completed")
                    Center(
                      child: _buildActionButton(Icons.payment, "Payment", Colors.green, () async {
                        SharedPreferences sh = await SharedPreferences.getInstance();
                        sh.setString('amt', salary_[index].toString());
                        sh.setString('vid', vid_[index].toString());
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const UserPaymentScreenPage()),
                        );
                      }),
                    ),
                ],
              ),
            ),
          );
        },
      ),




// Function to create action buttons

    );
  }
}
