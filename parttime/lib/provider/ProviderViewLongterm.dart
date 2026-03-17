// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:flutter/material.dart';
// import 'package:parttime/edit_long_jobpost.dart';
// import 'package:parttime/homedemo.dart'; // Ensure this import is correct for your HomePage
// import 'package:parttime/edit_jobpost.dart'; // Ensure this import is correct for your EditJobPage
// import 'package:shared_preferences/shared_preferences.dart';
//
// class viewrequestedlongterm extends StatefulWidget {
//   const viewrequestedlongterm({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<viewrequestedlongterm> createState() => _viewrequestedlongterm();
// }
//
// class _viewrequestedlongterm extends State<viewrequestedlongterm> {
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
import 'package:parttime/providerviewrequest.dart';
import 'package:parttime/seeker/HomeSeeker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class viewrequestedlongterm extends StatefulWidget {
  const viewrequestedlongterm({super.key, required this.title});

  final String title;

  @override
  State<viewrequestedlongterm> createState() => _viewrequestedlongterm();
}

/// Custom Widget for Icon + Label + Value
Widget _infoTile(IconData icon, String label, String value) {
  return Row(
    children: [
      Icon(icon, size: 18, color: Colors.blueGrey),
      const SizedBox(width: 6),
      Text(
        "$label: ",
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      Text(value, style: const TextStyle(color: Colors.black87)),
    ],
  );
}

class _viewrequestedlongterm extends State<viewrequestedlongterm> {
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
  List<String> plogo_ = <String>[];
  List<String> pname_ = <String>[];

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
    List<String> plogo = <String>[];
    List<String> pname = <String>[];

    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();

      String url = "$ip/view_requestedjobs_long";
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
        experience.add(arr[i]['experience']?.toString() ?? '');
        qualification.add(arr[i]['qualification']?.toString() ?? '');
        plogo.add(pref.getString("imgurl2").toString()+arr[i]['logo']!.toString() ?? '');
        pname.add(arr[i]['cname']?.toString() ?? '');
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
        plogo_ = plogo;
        pname_ = pname;
      });
    } catch (e) {
      print("Error ------------------- $e");
    }
  }




  // void navigateToEditPage(int index) {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (context) => Editlongjobpost(
  //         jobId: sid_[index],
  //         jobDescription: jobdescription_[index],
  //         fromDate: datefrom_[index],
  //         toDate: dateto_[index],
  //         status: status_[index],
  //         salary: date_[index],
  //         latitude: time_[index],
  //         longitude: sts_[index],
  //         timeFrom: sname_[index],
  //         timeTo: tname_[index],
  //         experience: experience_[index],
  //         qualification: qualification_[index],
  //
  //       ),
  //     ),
  //   );
  // }


  Future<void> cancelRequest(BuildContext context, String jobId, int index) async {
    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();

      String url = "$ip/seeker_cancel_request_long";
      var response = await http.post(
        Uri.parse(url),
        body: {'id': jobId}, // Pass the job ID to be canceled
      );

      var jsonResponse = json.decode(response.body);
      if (jsonResponse['status'] == 'ok') {
        // If successful, remove the canceled job from the list
        setState(() {
          sid_.removeAt(index);
          sname_.removeAt(index);
          tname_.removeAt(index);
          status_.removeAt(index);
          date_.removeAt(index);
          time_.removeAt(index);
          datefrom_.removeAt(index);
          dateto_.removeAt(index);
          jobdescription_.removeAt(index);
          plogo_.removeAt(index);
          pname_.removeAt(index);
          experience_.removeAt(index);
          qualification_.removeAt(index);
        });
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Request canceled successfully')));
      } else {
        // Handle error case
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to cancel request')));
      }
    } catch (e) {
      print("Error during cancellation: $e");
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Error occurred during cancellation')));
    }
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
        title: const Text(
          "Your Long-Term Posts",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true, // Centers the title
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade800, Colors.blue.shade500], // Gradient shades
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 4, // Adds a subtle shadow for depth
      ),

        body: WillPopScope(
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: sid_.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: SingleChildScrollView(  // Wrap with SingleChildScrollView
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Company Logo & Name
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                plogo_[index],
                                height: 50,
                                width: 50,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                pname_[index],
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        /// Job Details
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _infoTile(Icons.calendar_today, "From", datefrom_[index]),
                            _infoTile(Icons.calendar_today_outlined, "To", dateto_[index]),
                          ],
                        ),

                        const SizedBox(height: 12),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _infoTile(Icons.access_time, "Time From", sname_[index]),  // Changed to timeFrom
                            _infoTile(Icons.access_time_outlined, "Time To", tname_[index]),  // Changed to timeTo
                          ],
                        ),

                        const SizedBox(height: 12),

                        /// Job Description
                        const Text(
                          "Job Description:",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          jobdescription_[index],
                          style: TextStyle(color: Colors.grey[700]),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),

                        const SizedBox(height: 12),

                        /// Salary & Vacancies
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _infoTile(Icons.monetization_on, "Salary", date_[index]),
                            _infoTile(Icons.people, "Vacancies", time_[index]),
                          ],
                        ),

                        const SizedBox(height: 12),

                        /// Experience & Qualification
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _infoTile(Icons.star_border, "Experience", experience_[index]),

                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(  // Wrap the qualification text with Expanded
                              child: _infoTile(
                                Icons.school,
                                "Qualification",
                                qualification_[index],
                              ),
                            ),
                          ],
                        ),


                        const SizedBox(height: 16),

                        /// Buttons: Cancel Request
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                onPressed: () {
                                  cancelRequest(context, sid_[index], index);
                                },
                                child: const Text("Cancel Request"),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),





            onWillPop: () async {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SeekerHomeone()),
          );
          return true;
        },
      ),
    );
  }
}
