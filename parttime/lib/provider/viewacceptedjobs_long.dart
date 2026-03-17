import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';
import 'package:parttime/homedemo.dart'; // Ensure this import is correct for your HomePage
import 'package:parttime/edit_jobpost.dart'; // Ensure this import is correct for your EditJobPage
import 'package:parttime/provider/sent_complaint_long.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'feedback_long.dart';

class ViewAcceptedLong extends StatefulWidget {
  const ViewAcceptedLong({super.key, required this.title});

  final String title;

  @override
  State<ViewAcceptedLong> createState() => _ViewAcceptedLong();
}


// Helper function for job info tiles
Widget _buildInfoTile(IconData icon, String title, String value) {
  return Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: Colors.grey[200],
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: Colors.black54),
        const SizedBox(width: 6),
        Text(
          "$title: ",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 14),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );
}

// Helper function for buttons
Widget _buildActionButton(
    BuildContext context, String text, IconData icon, Color color, VoidCallback onPressed) {
  return ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      backgroundColor: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    ),
    onPressed: onPressed,
    icon: Icon(icon, size: 20, color: Colors.white),
    label: Text(text, style: const TextStyle(fontSize: 12, color: Colors.white)),
  );
}
class _ViewAcceptedLong extends State<ViewAcceptedLong> {
  String? _selectedOption;

  List<String> sid_ = <String>[];
  List<String> seekerid_ = <String>[];
  List<String> jobtimefrom_ = <String>[];
  List<String> jobtimeto_ = <String>[];
  List<String> salary_ = <String>[];
  List<String> seeker_name_ = <String>[];
  List<String> photo_ = <String>[];
  List<String> datefrom_ = <String>[];
  List<String> dateto_ = <String>[];
  List<String> date_ = <String>[];
  List<String> age_ = <String>[];

  Future<void> view_college() async {
    List<String> sid = <String>[];
    List<String> seekerid = <String>[];
    List<String> jobtimefrom = <String>[];
    List<String> jobtimeto = <String>[];
    List<String> salary = <String>[];
    List<String> seekerName = <String>[];
    List<String> photo = <String>[];
    List<String> datefrom = <String>[];
    List<String> dateto = <String>[];
    List<String> date = <String>[];
    List<String> age = <String>[];

    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();

      String url = "$ip/view_accepted_long";
      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);
      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        sid.add(arr[i]['id'].toString());
        seekerid.add(arr[i]['seekerid'].toString());
        age.add(arr[i]['age'].toString());
        jobtimefrom.add(arr[i]['jobtimefrom'].toString());
        jobtimeto.add(arr[i]['jobtimeto'].toString());
        salary.add(arr[i]['salary'].toString());
        seekerName.add(arr[i]['seeker_name'].toString());
        date.add(arr[i]['date'].toString());
        photo.add(pref.getString("imgurl2").toString()+arr[i]['photo'].toString());
        datefrom.add(arr[i]['datefrom'].toString());
        dateto.add(arr[i]['dateto'].toString());
      }

      setState(() {
        sid_ = sid;
        seekerid_ = seekerid;
        jobtimefrom_ = jobtimefrom;
        jobtimeto_ = jobtimeto;
        date_ = date;
        salary_ = salary;
        seeker_name_ = seekerName;
        photo_ = photo;
        datefrom_ = datefrom;
        dateto_ = dateto;
        age_ = age;
      });
    } catch (e) {
      print("Error ------------------- $e");
    }
  }

  // Function to show confirmation dialog for deleting a job
  // void showDeleteConfirmationDialog(BuildContext context, int index) {
  //   showDialog(
  //     context: context,
  //     barrierDismissible: false, // Prevents closing the dialog by tapping outside
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         title: Text('Are you sure?'),
  //         content: Text('Do you really want to delete this job post?'),
  //         actions: [
  //           TextButton(
  //             onPressed: () {
  //               Navigator.of(context).pop(); // Close the dialog if Cancel is pressed
  //             },
  //             child: Text('Cancel'),
  //           ),
  //           TextButton(
  //             onPressed: () async {
  //               // Perform the delete action
  //               await deleteJobPost(index);
  //               Navigator.of(context).pop(); // Close the dialog
  //             },
  //             child: Text('Delete'),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }

  // Function to delete the job post
  // Future<void> deleteJobPost(int index) async {
  //   SharedPreferences sh = await SharedPreferences.getInstance();
  //   String url = sh.getString('url') ?? '';
  //   final urls = Uri.parse(url + "/delete_jobpost");
  //
  //   try {
  //     final response = await http.post(urls, body: {
  //       'id': sid_[index],
  //     });
  //
  //     if (response.statusCode == 200) {
  //       String status = jsonDecode(response.body)['status'];
  //       if (status == 'ok') {
  //         Fluttertoast.showToast(msg: 'Job post deleted successfully!');
  //         Navigator.pushReplacement(
  //           context,
  //           MaterialPageRoute(builder: (context) => HomePage()),
  //         );
  //       } else {
  //         Fluttertoast.showToast(msg: 'Failed to delete job post.');
  //       }
  //     } else {
  //       Fluttertoast.showToast(msg: 'Error: Unable to delete job.');
  //     }
  //   } catch (e) {
  //     Fluttertoast.showToast(msg: 'Error: $e');
  //   }
  // }

  // void navigateToEditPage(int index) {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (context) => EditJobPage(
  //         jobId: sid_[index],
  //         jobDescription: age_[index],
  //         fromDate: datefrom_[index],
  //         toDate: dateto_[index],
  //         status: date_[index],
  //         salary: salary_[index],
  //         latitude: seeker_name_[index],
  //         longitude: photo_[index],
  //         timeFrom: jobtimefrom_[index],
  //         timeTo: jobtimeto_[index],
  //       ),
  //     ),
  //   );
  // }

  @override
  void initState() {
    super.initState();
    view_college();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Accepted jobs", style: TextStyle(color: Colors.white)),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange, Colors.orangeAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.work_history_outlined, color: Colors.black),
            onPressed: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (context) => NewPostPage()),
              // );
            },
          ),
        ],
      ),

      body: WillPopScope(
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: sid_.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Row for Name & Photo
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(50),
                            child: Image.network(
                              photo_[index],
                              height: 60,
                              width: 60,
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return const Center(child: CircularProgressIndicator());
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.broken_image, size: 60, color: Colors.red);
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              seeker_name_[index],
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),
                      const Divider(thickness: 1),

                      // Job Details in Grid
                      Wrap(
                        spacing: 10,
                        runSpacing: 6,
                        children: [
                          _buildInfoTile(Icons.date_range, "From", datefrom_[index]),
                          _buildInfoTile(Icons.date_range, "To", dateto_[index]),
                          _buildInfoTile(Icons.calendar_today, "Date", date_[index]),
                          _buildInfoTile(Icons.cake, "Age", age_[index]),
                          _buildInfoTile(Icons.attach_money, "Salary", salary_[index]),
                          _buildInfoTile(Icons.access_time, "Time", "${jobtimefrom_[index]} - ${jobtimeto_[index]}"),
                        ],
                      ),

                      const SizedBox(height: 12),
                      const Divider(thickness: 1),

                      // Action Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildActionButton(
                            context,
                            "Feedback",
                            Icons.feedback,
                            Colors.blue,
                                () async {
                              SharedPreferences sh = await SharedPreferences.getInstance();
                              sh.setString('sid', seekerid_[index].toString());
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const NewFeedbackPage_long(),
                                ),
                              );
                            },
                          ),
                          // _buildActionButton(
                          //   context,
                          //   "Payment",
                          //   Icons.payment,
                          //   Colors.green,
                          //       () async {
                          //     SharedPreferences sh = await SharedPreferences.getInstance();
                          //     sh.setString('amt', salary_[index].toString());
                          //   },
                          // ),
                          _buildActionButton(
                            context,
                            "Complaint",
                            Icons.report_problem,
                            Colors.red,
                                () async {
                              SharedPreferences sh = await SharedPreferences.getInstance();
                              sh.setString('sid', seekerid_[index].toString());
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const Send_complaints_long(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),



          onWillPop: () async {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const HomePage()),
          );
          return true;
        },
      ),
    );
  }
}
