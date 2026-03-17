//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:http/http.dart' as http;
//
// import 'ViewAcceptedJobsLong.dart';
//
// class SeekerviewacceptedShort extends StatefulWidget {
//   @override
//   _SeekerviewacceptedShortState createState() => _SeekerviewacceptedShortState();
// }
//
// class _SeekerviewacceptedShortState extends State<SeekerviewacceptedShort> {
//   List<String> sid_ = [];
//   List<String> sname_ = [];
//   List<String> tname_ = [];
//   List<String> date_ = [];
//   List<String> time_ = [];
//   List<String> sts_ = [];
//   List<String> datefrom_ = [];
//   List<String> dateto_ = [];
//   List<String> status_ = [];
//   List<String> jobdescription_ = [];
//   List<String> plogo_ = [];  // Company logo URLs
//   List<String> pname_ = [];
//
//   @override
//   void initState() {
//     super.initState();
//     viewLongterm();
//   }
//
//   Future<void> viewLongterm() async {
//     List<String> sid = [];
//     List<String> sname = [];
//     List<String> tname = [];
//     List<String> date = [];
//     List<String> time = [];
//     List<String> sts = [];
//     List<String> datefrom = [];
//     List<String> dateto = [];
//     List<String> status = [];
//     List<String> jobdescription = [];
//     List<String> plogo = [];  // Company logo URLs
//     List<String> pname = [];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String? ip = pref.getString("url");
//       String? lid = pref.getString("lid");
//
//       if (ip == null || lid == null) {
//         Fluttertoast.showToast(msg: "Error: Missing saved preferences.");
//         return;
//       }
//
//       String url = "$ip/seeker_view_acceptedjobs_short";
//       var data = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsondata = json.decode(data.body);
//
//       if (jsondata["status"] != "ok") {
//         Fluttertoast.showToast(msg: "Failed to load jobs");
//         return;
//       }
//
//       var arr = jsondata["data"];
//
//       for (var item in arr) {
//         sid.add(item['id'].toString());
//         jobdescription.add(item['jobdescription']?.toString() ?? '');
//         sname.add(item['jobtimefrom']?.toString() ?? '');
//         tname.add(item['jobtimeto']?.toString() ?? '');
//         date.add(item['salary']?.toString() ?? '');
//         time.add(item['lattitude']?.toString() ?? '');
//         sts.add(item['longitude']?.toString() ?? '');
//         status.add(item['status']?.toString() ?? '');
//         datefrom.add(item['datefrom']?.toString() ?? '');
//         dateto.add(item['dateto']?.toString() ?? '');
//         plogo.add("${pref.getString("imgurl2") ?? ''}${item['logo']?.toString() ?? ''}");  // Correctly adding the logo URL
//         pname.add(item['cname']?.toString() ?? '');
//       }
//
//       setState(() {
//         sid_ = sid;
//         sname_ = sname;
//         tname_ = tname;
//         date_ = date;
//         time_ = time;
//         sts_ = sts;
//         status_ = status;
//         datefrom_ = datefrom;
//         dateto_ = dateto;
//         jobdescription_ = jobdescription;
//         plogo_ = plogo;  // Store the logos
//         pname_ = pname;
//       });
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Error: ${e.toString()}");
//     }
//   }
//
//   void showCancelPopup(int index) {
//     TextEditingController reasonController = TextEditingController();
//
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text("Cancel Job"),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text("Please enter a reason for cancellation:"),
//               SizedBox(height: 10),
//               TextField(
//                 controller: reasonController,
//                 maxLines: 3,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(),
//                   hintText: "Enter reason here...",
//                 ),
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: Text("Close"),
//             ),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//               onPressed: () {
//                 cancelJob(index, reasonController.text);
//                 Navigator.pop(context);
//               },
//               child: Text("Confirm Cancellation"),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   Future<void> cancelJob(int index, String reason) async {
//     if (reason.isEmpty) {
//       Fluttertoast.showToast(msg: "Please enter a reason for cancellation.");
//       return;
//     }
//
//     try {
//       SharedPreferences pref = await SharedPreferences.getInstance();
//       String? url = pref.getString('url');
//       String? lid = pref.getString('lid');
//
//       if (url == null || lid == null) {
//         Fluttertoast.showToast(msg: "Error: Missing API URL.");
//         return;
//       }
//
//       final uri = Uri.parse("$url/cancel_job");
//       final response = await http.post(uri, body: {
//         'lid': lid,
//         'jobid': sid_[index],
//         'reason': reason,
//       });
//
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           Fluttertoast.showToast(msg: 'Job Cancelled Successfully');
//           setState(() {
//             sid_.removeAt(index);
//             sname_.removeAt(index);
//             tname_.removeAt(index);
//             date_.removeAt(index);
//             time_.removeAt(index);
//             sts_.removeAt(index);
//             status_.removeAt(index);
//             datefrom_.removeAt(index);
//             dateto_.removeAt(index);
//             jobdescription_.removeAt(index);
//             plogo_.removeAt(index);
//             pname_.removeAt(index);
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Cancellation Failed');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Error: ${e.toString()}");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Your Jobs"),
//         backgroundColor: Colors.blue,
//       ),
//       body: ListView.builder(
//         padding: EdgeInsets.all(16),
//         itemCount: sid_.length,
//         itemBuilder: (BuildContext context, int index) {
//           return Card(
//             margin: EdgeInsets.all(10),
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
//             elevation: 5,
//             child: Padding(
//               padding: EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Center(
//                     child: Image.network(
//                       plogo_[index],
//                       height: 50,
//                       width: 50,
//                       fit: BoxFit.contain,
//                       errorBuilder: (context, error, stackTrace) => Icon(Icons.error),
//                       loadingBuilder: (context, child, loadingProgress) {
//                         if (loadingProgress == null) return child;
//                         return Center(child: CircularProgressIndicator());
//                       },
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   _buildInfoRow("Company Name:", pname_[index]),
//                   _buildInfoRow("From Date:", datefrom_[index]),
//                   _buildInfoRow("To Date:", dateto_[index]),
//                   _buildInfoRow("Job Description:", jobdescription_[index]),
//                   _buildInfoRow("Salary:", date_[index]),
//                   _buildInfoRow("Time from:", sname_[index]),
//                   _buildInfoRow("Time to:", tname_[index]),
//                   SizedBox(height: 10),
//                   Center(
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//                       onPressed: () => showCancelPopup(index),
//                       child: Text("Cancel", style: TextStyle(color: Colors.white, fontSize: 16)),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildInfoRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         children: [
//           Expanded(flex: 2, child: Text(label, style: TextStyle(fontWeight: FontWeight.bold))),
//           Expanded(flex: 3, child: Text(value, maxLines: 2, overflow: TextOverflow.ellipsis)),
//         ],
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:parttime/seeker/send_complaint_against_provider.dart';
import 'package:parttime/seeker/wallet_new.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;

import 'HomeSeeker.dart';
import 'Seeker_profile.dart';
import 'ViewAcceptedJobsLong.dart';

class SeekerviewacceptedShort extends StatefulWidget {
  const SeekerviewacceptedShort({super.key});

  @override
  _SeekerviewacceptedShortState createState() =>
      _SeekerviewacceptedShortState();
}
    int _currentIndex = 2;

class _SeekerviewacceptedShortState extends State<SeekerviewacceptedShort> {
  List<String> sid_ = [];
  List<String> id_ = [];
  List<String> sname_ = [];
  List<String> tname_ = [];
  List<String> date_ = [];
  List<String> time_ = [];
  List<String> sts_ = [];
  List<String> datefrom_ = [];
  List<String> dateto_ = [];
  List<String> status_ = [];
  List<String> jobdescription_ = [];
  List<String> plogo_ = []; // Company logo URLs
  List<String> pname_ = [];
  List<String> pid_ = [];

  int _currentIndex = 1;

  @override
  void initState() {
    super.initState();
    viewLongterm();
  }
  Future<void> updateJobStatus(int index, String newStatus) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? url = pref.getString('url');
      String? lid = pref.getString('lid');

      if (url == null || lid == null) {
        Fluttertoast.showToast(msg: "Error: Missing API URL.");
        return;
      }

      final uri = Uri.parse("$url/update_status");
      final response = await http.post(uri, body: {
        'lid': lid,
        'rid': sid_[index], // Send job request ID
        'status': newStatus, // Either 'started' or 'completed'
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Job Status Updated to $newStatus');
          setState(() {
            status_[index] = newStatus; // Update UI
          });
        } else {
          Fluttertoast.showToast(msg: 'Failed to Update Job Status');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: ${e.toString()}");
    }
  }


  Future<void> viewLongterm() async {
    List<String> sid = [];
    List<String> id = [];
    List<String> sname = [];
    List<String> tname = [];
    List<String> date = [];
    List<String> time = [];
    List<String> sts = [];
    List<String> datefrom = [];
    List<String> dateto = [];
    List<String> status = [];
    List<String> jobdescription = [];
    List<String> plogo = []; // Company logo URLs
    List<String> pname = [];
    List<String> pid = [];

    try {
      final pref = await SharedPreferences.getInstance();
      String? ip = pref.getString("url");
      String? lid = pref.getString("lid");

      if (ip == null || lid == null) {
        Fluttertoast.showToast(msg: "Error: Missing saved preferences.");
        return;
      }

      String url = "$ip/seeker_view_acceptedjobs_short";
      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);

      if (jsondata["status"] != "ok") {
        Fluttertoast.showToast(msg: "Failed to load jobs");
        return;
      }

      var arr = jsondata["data"];

      for (var item in arr) {
        sid.add(item['id'].toString());
        id.add(item['rid'].toString());
        jobdescription.add(item['jobdescription']?.toString() ?? '');
        sname.add(item['jobtimefrom']?.toString() ?? '');
        tname.add(item['jobtimeto']?.toString() ?? '');
        date.add(item['salary']?.toString() ?? '');
        time.add(item['noof_vaccancy']?.toString() ?? '');
        sts.add(item['jobnumber']?.toString() ?? '');
        status.add(item['status']?.toString() ?? '');
        datefrom.add(item['datefrom']?.toString() ?? '');
        dateto.add(item['dateto']?.toString() ?? '');
        plogo.add("${pref.getString("imgurl2") ?? ''}${item['logo']?.toString() ?? ''}"); // Correctly adding the logo URL
        pname.add(item['cname']?.toString() ?? '');
        pid.add(item['cid']?.toString() ?? '');
      }

      setState(() {
        sid_ = sid;
        id_ = id;
        sname_ = sname;
        tname_ = tname;
        date_ = date;
        time_ = time;
        sts_ = sts;
        status_ = status;
        datefrom_ = datefrom;
        dateto_ = dateto;
        jobdescription_ = jobdescription;
        plogo_ = plogo; // Store the logos
        pname_ = pname;
        pid_ = pid;
      });
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: ${e.toString()}");
    }
  }

  void showCancelPopup(int index) {
    TextEditingController reasonController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Cancel Job"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Please enter a reason for cancellation:"),
              const SizedBox(height: 10),
              TextField(
                controller: reasonController,
                maxLines: 3,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Enter reason here...",
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                cancelJob(index, reasonController.text);
                Navigator.pop(context);
              },
              child: const Text("Confirm Cancellation"),
            ),
          ],
        );
      },
    );
  }

  Future<void> cancelJob(int index, String reason) async {
    if (reason.isEmpty) {
      Fluttertoast.showToast(msg: "Please enter a reason for cancellation.");
      return;
    }

    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? url = pref.getString('url');
      String? lid = pref.getString('lid');

      if (url == null || lid == null) {
        Fluttertoast.showToast(msg: "Error: Missing API URL.");
        return;
      }

      final uri = Uri.parse("$url/delete_accepted_job");
      final response = await http.post(uri, body: {
        'lid': lid,
        'job_id': sid_[index], // Send the job ID to the backend
        'reason': reason,
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Job Cancelled Successfully');
          setState(() {
            sid_.removeAt(index);
            sname_.removeAt(index);
            tname_.removeAt(index);
            date_.removeAt(index);
            time_.removeAt(index);
            sts_.removeAt(index);
            status_.removeAt(index);
            datefrom_.removeAt(index);
            dateto_.removeAt(index);
            jobdescription_.removeAt(index);
            plogo_.removeAt(index);
            pname_.removeAt(index);
            pid_.removeAt(index);
          });
        } else {
          Fluttertoast.showToast(msg: 'Cancellation Failed');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: ${e.toString()}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Jobs"),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const SeekerHomeone()),
            );
          },
        ),

      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: sid_.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            margin: const EdgeInsets.all(10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
            elevation: 5,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.network(
                      plogo_[index],
                      height: 50,
                      width: 50,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const Center(child: CircularProgressIndicator());
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  // _buildInfoRow("Company id:", pid_[index]),
                  _buildInfoRow("Company Name:", pname_[index]),
                  _buildInfoRow("From Date:", datefrom_[index]),
                  _buildInfoRow("To Date:", dateto_[index]),
                  _buildInfoRow("Job Description:", jobdescription_[index]),
                  _buildInfoRow("Salary:", date_[index]),
                  _buildInfoRow("Time from:", sname_[index]),
                  _buildInfoRow("Time to:", tname_[index]),
                  const SizedBox(height: 10),
                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      onPressed: () => showCancelPopup(index),
                      child: const Text("Cancel", style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),

                  ),
                  Center(
                    child:ElevatedButton(
                      onPressed: () async{
                        SharedPreferences sh=await SharedPreferences.getInstance();
                        sh.setString('sid', sid_[index].toString());
                        // Define Feedback button action
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Send_complaints(), // Replace with the actual Long Term page
                          ),
                        );
                      },
                      child: const Text('Complaint'),
                    ),

                  ),
                  Center(
                    child: status_[index] == "started"
                        ? ElevatedButton(
                      onPressed: () => updateJobStatus(index, "completed"),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      child: const Text('Complete Work'),
                    )
                        : ElevatedButton(
                      onPressed: () => updateJobStatus(index, "started"),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                      child: const Text('Start Work'),
                    ),
                  ),


                ],
              ),
            ),
          );
        },
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white, // Set background color
        selectedItemColor: Colors.blue, // Blue for selected item
        unselectedItemColor: Colors.blue[100], // Dimmed blue for unselected items
        type: BottomNavigationBarType.fixed, // Ensures background color is consistent
        currentIndex: _currentIndex,
        onTap: (int index) {
          setState(() {
            _currentIndex = index;
          });

          // Navigate based on the selected index with replacement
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

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))),
          Expanded(flex: 3, child: Text(value, maxLines: 2, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}
