// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:flutter/material.dart';
// import 'package:parttime/edit_long_jobpost.dart';
// import 'package:parttime/homedemo.dart'; // Ensure this import is correct for your HomePage
// import 'package:parttime/edit_jobpost.dart'; // Ensure this import is correct for your EditJobPage
// import 'package:shared_preferences/shared_preferences.dart';
//
// class viewlongterm extends StatefulWidget {
//   const viewlongterm({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<viewlongterm> createState() => _viewlongterm();
// }
//
// class _viewlongterm extends State<viewlongterm> {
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



import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';
import 'package:parttime/edit_long_jobpost.dart';
import 'package:parttime/homedemo.dart'; // Ensure this import is correct for your HomePage
import 'package:parttime/edit_jobpost.dart'; // Ensure this import is correct for your EditJobPage
import 'package:parttime/provider/viewacceptedjobs_long.dart';
import 'package:shared_preferences/shared_preferences.dart';

class viewlongterm extends StatefulWidget {
  const viewlongterm({super.key, required this.title});

  final String title;

  @override
  State<viewlongterm> createState() => _viewlongterm();
}

Widget _buildInfoRow(IconData icon, String label, String value, {bool isLongText = false}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      crossAxisAlignment: isLongText ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Icon(icon, size: 18, color: Colors.blueGrey),
        const SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: const TextStyle(fontSize: 15, color: Colors.black87),
            overflow: isLongText ? TextOverflow.ellipsis : TextOverflow.visible,
            maxLines: isLongText ? 3 : 1,
          ),
        ),
      ],
    ),
  );
}

/// Utility function for buttons
Widget _buildActionButton(IconData icon, String text, Color color, VoidCallback onPressed) {
  return ElevatedButton.icon(
    icon: Icon(icon, size: 18),
    label: Text(text),
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    onPressed: onPressed,
  );
}

class _viewlongterm extends State<viewlongterm> {
  List<String> sid_ = <String>[];
  List<String> sname_ = <String>[];
  List<String> tname_ = <String>[];
  List<String> date_ = <String>[];
  List<String> time_ = <String>[];
  List<String> sts_ = <String>[];
  List<String> datefrom_ = <String>[];
  List<String> dateto_ = <String>[];
  List<String> status_ = <String>[];
  List<String> jobdescription_ = <String>[];
  List<String> experience_ = <String>[];
  List<String> qualification_ = <String>[];

  Future<void> view_longterm() async {
    List<String> sid = <String>[];
    List<String> sname = <String>[];
    List<String> tname = <String>[];
    List<String> date = <String>[];
    List<String> time = <String>[];
    List<String> sts = <String>[];
    List<String> datefrom = <String>[];
    List<String> dateto = <String>[];
    List<String> status = <String>[];
    List<String> jobdescription = <String>[];
    List<String> experience = <String>[];
    List<String> qualification = <String>[];

    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();

      String url = "$ip/viewlongjob";
      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);
      print(jsondata);
      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        sid.add(arr[i]['id'].toString());  // Using the correct key for ID
        jobdescription.add(arr[i]['jobdescription']?.toString() ?? '');  // Ensure no null values
        sname.add(arr[i]['jobtimefrom']?.toString() ?? '');  // Ensure no null values
        tname.add(arr[i]['jobtimeto']?.toString() ?? '');  // Ensure no null values
        date.add(arr[i]['salary']?.toString() ?? '');  // Ensure no null values
        time.add(arr[i]['noof_vaccancy']?.toString() ?? '');  // Ensure no null values
        sts.add(arr[i]['jobnumber']?.toString() ?? '');  // Ensure no null values
        status.add(arr[i]['status']?.toString() ?? '');  // Ensure no null values
        datefrom.add(arr[i]['datefrom']?.toString() ?? '');  // Ensure no null values
        dateto.add(arr[i]['dateto']?.toString() ?? '');  // Ensure no null values
        experience.add(arr[i]['experience']?.toString() ?? '');  // Ensure no null values
        qualification.add(arr[i]['qualification']?.toString() ?? '');  // Ensure no null values
      }

      setState(() {
        sid_ = sid;
        sname_ = sname;
        tname_ = tname;
        status_ = status;
        date_ = date;
        time_ = time;
        sts_ = sts;
        datefrom_ = datefrom;
        dateto_ = dateto;
        jobdescription_ = jobdescription;
        experience_ = experience;
        qualification_ = qualification;
      });
    } catch (e) {
      print("Error ------------------- $e");
    }
  }

  void showDeleteConfirmationDialog(BuildContext context, int index) {
    showDialog(
      context: context,
      barrierDismissible: false, // Prevents closing the dialog by tapping outside
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Are you sure?'),
          content: const Text('Do you really want to delete this job post?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog if Cancel is pressed
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                // Perform the delete action
                await deleteJobPost(index);
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  Future<void> deleteJobPost(int index) async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url') ?? '';
    final urls = Uri.parse("$url/delete_long_jobpost");
    print(urls);
    print('==================');

    try {
      final response = await http.post(urls, body: {
        'id': sid_[index],
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        print(status);
        print('=============status=====');
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Job post deleted successfully!');
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomePage()),
          );
        } else {
          Fluttertoast.showToast(msg: 'Failed to delete job post.');
        }
      } else {
        Fluttertoast.showToast(msg: 'Error: Unable to delete job.');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Error: $e');
    }
  }


  void navigateToEditPage(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Editlongjobpost(
          jobId: sid_[index],
          jobDescription: jobdescription_[index],
          fromDate: datefrom_[index],
          toDate: dateto_[index],
          status: status_[index],
          salary: date_[index],
          latitude: time_[index],
          longitude: sts_[index],
          timeFrom: sname_[index],
          timeTo: tname_[index],
          experience: experience_[index],
          qualification: qualification_[index],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    view_longterm();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Posts", style: TextStyle(color: Colors.white)),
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
      body:
        WillPopScope(
        onWillPop: () async {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
      return true;
    },
    child: ListView.builder(
    physics: const BouncingScrollPhysics(),
    itemCount: sid_.length,
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
    itemBuilder: (BuildContext context, int index) {
    return Card(
    margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
    elevation: 5,
    shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(15),
    ),
    child: Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(15),
    gradient: const LinearGradient(
    colors: [Colors.white, Colors.white],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    ),
    ),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    _buildInfoRow(Icons.calendar_today, "From Date:", datefrom_[index]),
    _buildInfoRow(Icons.calendar_today_outlined, "To Date:", dateto_[index]),
    _buildInfoRow(Icons.access_time, "Time from:", sname_[index]),
    _buildInfoRow(Icons.access_time_filled, "Time to:", tname_[index]),
    _buildInfoRow(Icons.info, "Status:", status_[index]),
    const Divider(),
    _buildInfoRow(Icons.description, "Job Description:", jobdescription_[index], isLongText: true),
    const Divider(),
    _buildInfoRow(Icons.monetization_on, "Salary:", date_[index]),
    _buildInfoRow(Icons.people, "No of vacancies:", time_[index]),
    _buildInfoRow(Icons.numbers, "Job Number:", sts_[index]),
    _buildInfoRow(Icons.work, "Experience:", experience_[index]),
    _buildInfoRow(Icons.school, "Qualification:", qualification_[index]),

    const SizedBox(height: 10),
    Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    _buildActionButton(Icons.edit, "Edit", Colors.blue, () => navigateToEditPage(index)),
    const SizedBox(width: 10),
    _buildActionButton(Icons.delete, "Delete", Colors.red, () => showDeleteConfirmationDialog(context, index)),
    ],
    ),
    ],
    ),
    ),
    );
    },
    ),
    ),
    );
  }
}
