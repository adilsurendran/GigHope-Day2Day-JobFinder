// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:flutter/material.dart';
// import 'package:parttime/homedemo.dart'; // Ensure this import is correct for your HomePage
// import 'package:parttime/edit_jobpost.dart'; // Ensure this import is correct for your EditJobPage
// import 'package:parttime/seeker/HomeSeeker.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ViewRequestedJobs extends StatefulWidget {
//   const ViewRequestedJobs({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<ViewRequestedJobs> createState() => _ViewRequestedJobs();
// }
//
// class _ViewRequestedJobs extends State<ViewRequestedJobs> {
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
//   List<String> plogo_ = <String>[];
//   List<String> pname_ = <String>[];
//
//   Future<void> view_college() async {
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
//     List<String> plogo = <String>[];
//     List<String> pname = <String>[];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url").toString();
//       String lid = pref.getString("lid").toString();
//
//       String url = ip + "/view_requestedjobs";
//       var data = await http.post(Uri.parse(url), body: {'id': lid});
//       var jsondata = json.decode(data.body);
//       var arr = jsondata["data"];
//
//       for (int i = 0; i < arr.length; i++) {
//         sid.add(arr[i]['id'].toString());
//         jobdescription.add(arr[i]['jobdescription'].toString());
//         sname.add(arr[i]['jobtimefrom'].toString());
//         tname.add(arr[i]['jobtimeto'].toString());
//         date.add(arr[i]['salary'].toString());
//         time.add(arr[i]['lattitude'].toString());
//         status.add(arr[i]['status'].toString());
//         sts.add(arr[i]['longitude'].toString());
//         datefrom.add(arr[i]['datefrom'].toString());
//         dateto.add(arr[i]['dateto'].toString());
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
//         plogo_ = plogo;
//         pname_ = pname;
//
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
//   //
//   // // Function to delete the job post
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
//   //
//   // void navigateToEditPage(int index) {
//   //   Navigator.push(
//   //     context,
//   //     MaterialPageRoute(
//   //       builder: (context) => EditJobPage(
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
//         title: Text("Your Posts", style: TextStyle(color: Colors.white)),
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
//                                 // Flexible to ensure job description text doesn't overflow
//                                 Flexible(
//                                   flex: 3,
//                                   child: Text(
//                                     jobdescription_[index],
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
//                             // Row(
//                             //   mainAxisAlignment: MainAxisAlignment.center,
//                             //   children: [
//                             //     ElevatedButton(
//                             //       onPressed: () => navigateToEditPage(index),
//                             //       child: Text('Edit'),
//                             //     ),
//                             //     SizedBox(width: 10),
//                             //     ElevatedButton(
//                             //       onPressed: () => showDeleteConfirmationDialog(context, index),
//                             //       child: Text('Delete'),
//                             //     ),
//                             //   ],
//                             // ),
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
import 'package:parttime/homedemo.dart'; // Ensure this import is correct for your HomePage
import 'package:parttime/edit_jobpost.dart'; // Ensure this import is correct for your EditJobPage
import 'package:parttime/seeker/HomeSeeker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ViewRequestedJobs extends StatefulWidget {
  const ViewRequestedJobs({super.key, required this.title});

  final String title;

  @override
  State<ViewRequestedJobs> createState() => _ViewRequestedJobs();
}

class _ViewRequestedJobs extends State<ViewRequestedJobs> {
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
  List<String> plogo_ = <String>[];
  List<String> pname_ = <String>[];

  Future<void> view_college() async {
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
    List<String> plogo = <String>[];
    List<String> pname = <String>[];

    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();

      String url = "$ip/view_requestedjobs";
      var data = await http.post(Uri.parse(url), body: {'id': lid});
      var jsondata = json.decode(data.body);
      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        sid.add(arr[i]['id'].toString());
        jobdescription.add(arr[i]['jobdescription'].toString());
        sname.add(arr[i]['jobtimefrom'].toString());
        tname.add(arr[i]['jobtimeto'].toString());
        date.add(arr[i]['salary'].toString());
        time.add(arr[i]['noof_vaccancy'].toString());
        status.add(arr[i]['status'].toString());
        sts.add(arr[i]['jobnumber'].toString());
        datefrom.add(arr[i]['datefrom'].toString());
        dateto.add(arr[i]['dateto'].toString());
        plogo.add(pref.getString("imgurl2").toString() + arr[i]['logo']!.toString() ?? '');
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
        plogo_ = plogo;
        pname_ = pname;
      });
    } catch (e) {
      print("Error ------------------- $e");
    }
  }

  Future<void> cancelRequest(BuildContext context, String jobId, int index) async {
    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();

      String url = "$ip/seeker_cancel_request_short";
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
    view_college();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Posts", style: TextStyle(color: Colors.white)),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.blue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: WillPopScope(
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: sid_.length,
          itemBuilder: (BuildContext context, int index) {
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(16),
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
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.error, color: Colors.red),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            pname_[index],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    const SizedBox(height: 10),

                    // Date Range
                    Row(
                      children: [
                        const Icon(Icons.date_range, color: Colors.blue),
                        const SizedBox(width: 8),
                        Text(
                          "${datefrom_[index]} - ${dateto_[index]}",
                          style: const TextStyle(fontSize: 16, color: Colors.black54),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Time Range
                    Row(
                      children: [
                        const Icon(Icons.access_time, color: Colors.orange),
                        const SizedBox(width: 8),
                        Text(
                          "${sname_[index]} - ${tname_[index]}",
                          style: const TextStyle(fontSize: 16, color: Colors.black54),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Job Status
                    Row(
                      children: [
                        const Icon(Icons.info, color: Colors.green),
                        const SizedBox(width: 8),
                        Text(
                          "Status: ${status_[index]}",
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Job Description
                    Row(
                      children: [
                        const Icon(Icons.description, color: Colors.purple),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            jobdescription_[index],
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 15, color: Colors.black87),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Salary
                    Row(
                      children: [
                        const Icon(Icons.attach_money, color: Colors.green),
                        const SizedBox(width: 8),
                        Text(
                          "Salary: ${date_[index]}",
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Vacancies
                    Row(
                      children: [
                        const Icon(Icons.people, color: Colors.blueAccent),
                        const SizedBox(width: 8),
                        Text(
                          "Vacancies: ${time_[index]}",
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Cancel Request Button
                    Align(
                      alignment: Alignment.centerRight,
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
