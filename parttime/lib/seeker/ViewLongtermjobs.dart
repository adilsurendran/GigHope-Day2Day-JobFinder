
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:flutter/material.dart';
// import 'package:parttime/edit_long_jobpost.dart';
// import 'package:parttime/homedemo.dart'; // Ensure this import is correct for your HomePage
// import 'package:parttime/edit_jobpost.dart'; // Ensure this import is correct for your EditJobPage
// import 'package:shared_preferences/shared_preferences.dart';
//
// class viewlongtermseeker extends StatefulWidget {
//   const viewlongtermseeker({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<viewlongtermseeker> createState() => _viewlongtermseeker();
// }
//
// class _viewlongtermseeker extends State<viewlongtermseeker> {
//   List<String> sid_ = <String>[];
//   List<String> sname_ = <String>[];
//   List<String> tname_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> time_ = <String>[];
//   List<String> sts_ = <String>[];
//   List<String> datefrom_ = <String>[];
//   List<String> dateto_ = <String>[];
//   List<String> status_ = <String>[];
//   List<String> jobdescription_ = <String>[];
//   List<String> experience_ = <String>[];
//   List<String> qualification_ = <String>[];
//
//   Future<void> view_longterm() async {
//     List<String> sid = <String>[];
//     List<String> sname = <String>[];
//     List<String> tname = <String>[];
//     List<String> date = <String>[];
//     List<String> time = <String>[];
//     List<String> sts = <String>[];
//     List<String> datefrom = <String>[];
//     List<String> dateto = <String>[];
//     List<String> status = <String>[];
//     List<String> jobdescription = <String>[];
//     List<String> experience = <String>[];
//     List<String> qualification = <String>[];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url").toString();
//       String lid = pref.getString("lid").toString();
//
//       String url = ip + "/viewlongjob";
//       var data = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsondata = json.decode(data.body);
//       print(jsondata);
//       var arr = jsondata["data"];
//
//       for (int i = 0; i < arr.length; i++) {
//         sid.add(arr[i]['sid'].toString());  // Using the correct key for ID
//         jobdescription.add(arr[i]['jobdescription']?.toString() ?? '');  // Ensure no null values
//         sname.add(arr[i]['sname']?.toString() ?? '');  // Ensure no null values
//         tname.add(arr[i]['tname']?.toString() ?? '');  // Ensure no null values
//         date.add(arr[i]['date']?.toString() ?? '');  // Ensure no null values
//         time.add(arr[i]['time']?.toString() ?? '');  // Ensure no null values
//         sts.add(arr[i]['sts']?.toString() ?? '');  // Ensure no null values
//         status.add(arr[i]['status']?.toString() ?? '');  // Ensure no null values
//         datefrom.add(arr[i]['datefrom']?.toString() ?? '');  // Ensure no null values
//         dateto.add(arr[i]['dateto']?.toString() ?? '');  // Ensure no null values
//         experience.add(arr[i]['experience']?.toString() ?? '');  // Ensure no null values
//         qualification.add(arr[i]['qualification']?.toString() ?? '');  // Ensure no null values
//       }
//
//
//       setState(() {
//         sid_ = sid;
//         sname_ = sname;
//         tname_ = tname;
//         status_ = status;
//         date_ = date;
//         time_ = time;
//         sts_ = sts;
//         datefrom_ = datefrom;
//         dateto_ = dateto;
//         jobdescription_ = jobdescription;
//         experience_ = experience;
//         qualification_ = qualification;
//       });
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//     }
//   }
//
//   // Function to show confirmation dialog for deleting a job
//   void showDeleteConfirmationDialog(BuildContext context, int index) {
//     showDialog(
//       context: context,
//       barrierDismissible: false, // Prevents closing the dialog by tapping outside
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text('Are you sure?'),
//           content: Text('Do you really want to delete this job post?'),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop(); // Close the dialog if Cancel is pressed
//               },
//               child: Text('Cancel'),
//             ),
//             TextButton(
//               onPressed: () async {
//                 // Perform the delete action
//                 // await deleteJobPost(index);
//                 // Navigator.of(context).pop(); // Close the dialog
//               },
//               child: Text('Delete'),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   // Function to delete the job post
//   // Future<void> deleteJobPost(int index) async {
//   //   SharedPreferences sh = await SharedPreferences.getInstance();
//   //   String url = sh.getString('url') ?? '';
//   //   String lid = sh.getString('lid') ?? '';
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
//   void navigateToEditPage(int index) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => Editlongjobpost(
//           jobId: sid_[index],
//           jobDescription: jobdescription_[index],
//           fromDate: datefrom_[index],
//           toDate: dateto_[index],
//           status: status_[index],
//           salary: date_[index],
//           latitude: time_[index],
//           longitude: sts_[index],
//           timeFrom: sname_[index],
//           timeTo: tname_[index],
//           experience: experience_[index],
//           qualification: qualification_[index],
//         ),
//       ),
//     );
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     view_longterm();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Your Long-Term Posts", style: TextStyle(color: Colors.white)),
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.teal, Colors.white],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//       ),
//       body: WillPopScope(
//         child: ListView.builder(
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
//                       height: 480,
//                       child: Card(
//                         clipBehavior: Clip.antiAliasWithSaveLayer,
//                         child: Column(
//                           children: [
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
//
//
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
//                                 Flexible(flex: 3, child: Text(sname_[index])),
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
//                                 Flexible(flex: 3, child: Text(tname_[index])),
//                               ],
//                             ),
//
//
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Status: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(status_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Job Description: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(jobdescription_[index])),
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
//                                     "Latitude: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(time_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Longitude: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(sts_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Experience: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(experience_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Qualification: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(qualification_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 ElevatedButton(
//                                   onPressed: () => navigateToEditPage(index),
//                                   child: Text('Edit'),
//                                 ),
//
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


//
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:flutter/material.dart';
// import 'package:parttime/edit_long_jobpost.dart';
// import 'package:parttime/homedemo.dart'; // Ensure this import is correct for your HomePage
// import 'package:parttime/edit_jobpost.dart'; // Ensure this import is correct for your EditJobPage
// import 'package:parttime/providerviewrequest.dart';
// import 'package:parttime/seeker/HomeSeeker.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../provider/ProviderViewLongterm.dart';
//
// class viewlongtermseeker extends StatefulWidget {
//   const viewlongtermseeker({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<viewlongtermseeker> createState() => _viewlongtermseeker();
// }
//
// class _viewlongtermseeker extends State<viewlongtermseeker> {
//   List<String> sid_ = <String>[];
//   List<String> sname_ = <String>[];
//   List<String> tname_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> time_ = <String>[];
//   List<String> sts_ = <String>[];
//   List<String> datefrom_ = <String>[];
//   List<String> dateto_ = <String>[];
//   List<String> status_ = <String>[];
//   List<String> jobdescription_ = <String>[];
//   List<String> experience_ = <String>[];
//   List<String> qualification_ = <String>[];
//   List<String> plogo_ = <String>[];
//   List<String> pname_ = <String>[];
//
//   Future<void> view_longterm() async {
//     List<String> sid = <String>[];
//     List<String> sname = <String>[];
//     List<String> tname = <String>[];
//     List<String> date = <String>[];
//     List<String> time = <String>[];
//     List<String> sts = <String>[];
//     List<String> datefrom = <String>[];
//     List<String> dateto = <String>[];
//     List<String> status = <String>[];
//     List<String> jobdescription = <String>[];
//     List<String> experience = <String>[];
//     List<String> qualification = <String>[];
//     List<String> plogo = <String>[];
//     List<String> pname = <String>[];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url").toString();
//       String lid = pref.getString("lid").toString();
//
//       String url = ip + "/seekerview_longjobs";
//       var data = await http.post(Uri.parse(url), body: {
//         'lid': lid,
//         'lon': pref.getString("lon").toString(),
//         'lat': pref.getString("lat").toString(),
//
//
//       });
//       var jsondata = json.decode(data.body);
//       print(jsondata);
//       var arr = jsondata["data"];
//
//       for (int i = 0; i < arr.length; i++) {
//         sid.add(arr[i]['id'].toString());  // Using the correct key for ID
//         jobdescription.add(arr[i]['jobdescription']?.toString() ?? '');  // Ensure no null values
//         sname.add(arr[i]['jobtimefrom']?.toString() ?? '');  // Ensure no null values
//         tname.add(arr[i]['jobtimeto']?.toString() ?? '');  // Ensure no null values
//         date.add(arr[i]['salary']?.toString() ?? '');  // Ensure no null values
//         time.add(arr[i]['noof_vaccancy']?.toString() ?? '');  // Ensure no null values
//         sts.add(arr[i]['jobnumber']?.toString() ?? '');  // Ensure no null values
//         status.add(arr[i]['status']?.toString() ?? '');  // Ensure no null values
//         datefrom.add(arr[i]['datefrom']?.toString() ?? '');  // Ensure no null values
//         dateto.add(arr[i]['dateto']?.toString() ?? '');  // Ensure no null values
//         experience.add(arr[i]['experience']?.toString() ?? '');
//         qualification.add(arr[i]['qualification']?.toString() ?? '');
//         plogo.add(pref.getString("imgurl2").toString()+arr[i]['logo']!.toString() ?? '');
//         pname.add(arr[i]['cname']?.toString() ?? '');
//       }
//
//       setState(() {
//         sid_ = sid;
//         sname_ = sname;
//         tname_ = tname;
//         status_ = status;
//         date_ = date;
//         time_ = time;
//         sts_ = sts;
//         datefrom_ = datefrom;
//         dateto_ = dateto;
//         jobdescription_ = jobdescription;
//         experience_ = experience;
//         qualification_ = qualification;
//         plogo_ = plogo;
//         pname_ = pname;
//       });
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//     }
//   }
//
//
//
//
//   // void navigateToEditPage(int index) {
//   //   Navigator.push(
//   //     context,
//   //     MaterialPageRoute(
//   //       builder: (context) => Editlongjobpost(
//   //         jobId: sid_[index],
//   //         jobDescription: jobdescription_[index],
//   //         fromDate: datefrom_[index],
//   //         toDate: dateto_[index],
//   //         status: status_[index],
//   //         salary: date_[index],
//   //         latitude: time_[index],
//   //         longitude: sts_[index],
//   //         timeFrom: sname_[index],
//   //         timeTo: tname_[index],
//   //         experience: experience_[index],
//   //         qualification: qualification_[index],
//   //
//   //       ),
//   //     ),
//   //   );
//   // }
//
//   @override
//   void initState() {
//     super.initState();
//     view_longterm();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Your Long-Term Posts", style: TextStyle(color: Colors.white)),
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.teal, Colors.white],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//       ),
//       body: WillPopScope(
//         child: ListView.builder(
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
//                             SizedBox(height: 16),
//
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Logo: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(
//                                   flex: 3,
//                                   child: Image.network(
//                                     plogo_[index], // The URL of the logo image
//                                     height: 50, // Set desired height
//                                     width: 50, // Set desired width
//                                     fit: BoxFit.contain, // Adjust image to fit within the dimensions
//                                     errorBuilder: (context, error, stackTrace) => Icon(Icons.error), // Placeholder for errors
//                                     loadingBuilder: (context, child, loadingProgress) {
//                                       if (loadingProgress == null) {
//                                         return child; // Image loaded successfully
//                                       }
//                                       return Center(
//                                         child: CircularProgressIndicator(
//                                           value: loadingProgress.expectedTotalBytes != null
//                                               ? loadingProgress.cumulativeBytesLoaded /
//                                               loadingProgress.expectedTotalBytes!
//                                               : null, // Show loading progress
//                                         ),
//                                       );
//                                     },
//                                   ),
//                                 ),
//                               ],
//                             ),
//
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Company Name: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(pname_[index])),
//                               ],
//                             ),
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
//                                     "Time from: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(sname_[index])),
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
//                                 Flexible(flex: 3, child: Text(tname_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Status: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(status_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Job Description: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 // Wrap job description in an Expanded widget to make it flexible
//                                 Flexible(
//                                   flex: 3,
//                                   child: Text(
//                                     jobdescription_[index],
//                                     overflow: TextOverflow.ellipsis, // Optional: truncate if too long
//                                     maxLines: 3, // Optional: limit the number of lines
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
//                                     "No of vaccancies: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(time_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             // Row(
//                             //   children: [
//                             //     SizedBox(width: 10),
//                             //     Flexible(
//                             //       flex: 2,
//                             //       child: Text(
//                             //         "Longitude: ",
//                             //         style: TextStyle(fontWeight: FontWeight.bold),
//                             //       ),
//                             //     ),
//                             //     Flexible(flex: 3, child: Text(sts_[index])),
//                             //   ],
//                             // ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Experience: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(experience_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 SizedBox(width: 10),
//                                 Flexible(
//                                   flex: 2,
//                                   child: Text(
//                                     "Qualification: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(flex: 3, child: Text(qualification_[index])),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             ElevatedButton(
//                               onPressed: () async {
//                                 SharedPreferences sh = await SharedPreferences.getInstance();
//                                 String url = sh.getString('url').toString();
//                                 final urls = Uri.parse(url + "/send_request_long"); // For long term
//
//                                 try {
//                                   final response = await http.post(
//                                     urls,
//                                     body: {
//                                       'lid': sh.getString("lid").toString(),
//                                       'vaccacyid': sid_[index].toString(),
//                                       'type': 'long', // Long-term request
//                                     },
//                                   );
//
//                                   if (response.statusCode == 200) {
//                                     String statusx = jsonDecode(response.body)['status'];
//                                     if (statusx == 'ok') {
//                                       Fluttertoast.showToast(msg: 'Success');
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(builder: (context) => viewrequestedlongterm(title: '',)), // Navigate with 'long'
//                                       );
//                                     } else if (statusx == "exist") {
//                                       Fluttertoast.showToast(msg: 'Already requested.');
//                                     } else {
//                                       Fluttertoast.showToast(msg: 'Invalid username or password');
//                                     }
//                                   } else {
//                                     Fluttertoast.showToast(msg: 'Network Error');
//                                   }
//                                 } catch (e) {
//                                   Fluttertoast.showToast(msg: e.toString());
//                                 } finally {
//                                   setState(() {});
//                                 }
//                               },
//                               child: Text('Request Now'),
//                             ),
//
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
//             MaterialPageRoute(builder: (context) => SeekerHomeone()),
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
import 'package:shared_preferences/shared_preferences.dart';

class viewlongtermseeker extends StatefulWidget {
  const viewlongtermseeker({super.key, required this.title});

  final String title;

  @override
  State<viewlongtermseeker> createState() => _viewlongtermseekerState();
}

class _viewlongtermseekerState extends State<viewlongtermseeker> {
  List<String> sid_ = [];
  List<String> sname_ = [];
  List<String> tname_ = [];
  List<String> date_ = [];
  List<String> time_ = [];
  List<String> sts_ = [];
  List<String> datefrom_ = [];
  List<String> dateto_ = [];
  List<String> status_ = [];
  List<String> jobdescription_ = [];
  List<String> experience_ = [];
  List<String> qualification_ = [];
  List<String> plogo_ = [];
  List<String> pname_ = [];

  Future<void> viewLongTermJobs() async {
    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url") ?? "";
      String lid = pref.getString("lid") ?? "";

      String url = "$ip/seekerview_longjobs";
      var response = await http.post(Uri.parse(url), body: {
        'lid': lid,
        'lon': pref.getString("lon") ?? "",
        'lat': pref.getString("lat") ?? "",
      });

      var jsondata = json.decode(response.body);
      var arr = jsondata["data"];

      setState(() {
        sid_ = arr.map<String>((item) => item['id'].toString()).toList();
        jobdescription_ = arr.map<String>((item) => item['jobdescription']?.toString() ?? '').toList();
        sname_ = arr.map<String>((item) => item['jobtimefrom']?.toString() ?? '').toList();
        tname_ = arr.map<String>((item) => item['jobtimeto']?.toString() ?? '').toList();
        date_ = arr.map<String>((item) => item['salary']?.toString() ?? '').toList();
        time_ = arr.map<String>((item) => item['noof_vaccancy']?.toString() ?? '').toList();
        status_ = arr.map<String>((item) => item['status']?.toString() ?? '').toList();
        datefrom_ = arr.map<String>((item) => item['datefrom']?.toString() ?? '').toList();
        dateto_ = arr.map<String>((item) => item['dateto']?.toString() ?? '').toList();
        experience_ = arr.map<String>((item) => item['experience']?.toString() ?? '').toList();
        qualification_ = arr.map<String>((item) => item['qualification']?.toString() ?? '').toList();
        plogo_ = arr.map<String>((item) => "${pref.getString("imgurl2")}${item['logo']}".toString()).toList();
        pname_ = arr.map<String>((item) => item['cname']?.toString() ?? '').toList();
      });
    } catch (e) {
      print("Error fetching jobs: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    viewLongTermJobs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Long-Term Jobs", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: sid_.length,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 6,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Company Logo
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            plogo_[index],
                            height: 50,
                            width: 50,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => const Icon(Icons.error, size: 50, color: Colors.red),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            pname_[index],
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Divider(color: Colors.grey.shade300),

                    _buildJobDetailRow("From Date:", datefrom_[index]),
                    _buildJobDetailRow("To Date:", dateto_[index]),
                    _buildJobDetailRow("Time:", "${sname_[index]} - ${tname_[index]}"),
                    _buildJobDetailRow("Status:", status_[index]),
                    _buildJobDetailRow("Description:", jobdescription_[index]),
                    _buildJobDetailRow("Salary:", "₹${date_[index]}"),
                    _buildJobDetailRow("Vacancies:", time_[index]),
                    _buildJobDetailRow("Experience:", experience_[index]),
                    _buildJobDetailRow("Qualification:", qualification_[index]),

                    const SizedBox(height: 10),
                    Center(
                      child: ElevatedButton(
                        onPressed: () => sendJobRequest(index),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                        ),
                        child: const Text('Request Now', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          viewLongTermJobs();
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.refresh, color: Colors.white),
      ),
    );
  }

  Widget _buildJobDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> sendJobRequest(int index) async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url') ?? "";
      final Uri requestUrl = Uri.parse("$url/send_request_long");

      final response = await http.post(
        requestUrl,
        body: {
          'lid': sh.getString("lid") ?? "",
          'vaccacyid': sid_[index],
          'type': 'long',
        },
      );

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        Fluttertoast.showToast(msg: status == 'ok' ? 'Success' : (status == "exist" ? 'Already requested' : 'Error'));
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }
}
