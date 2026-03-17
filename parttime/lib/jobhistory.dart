import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';
import 'package:parttime/homedemo.dart'; // Ensure this import is correct for your HomePage
import 'package:parttime/edit_jobpost.dart'; // Ensure this import is correct for your EditJobPage
import 'package:shared_preferences/shared_preferences.dart';

class JobHistory extends StatefulWidget {
  const JobHistory({super.key, required this.title});

  final String title;

  @override
  State<JobHistory> createState() => _JobHistory();
}


// Helper Widget for Clean UI
Widget _buildDetailRow(String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$label: ", style: const TextStyle(fontWeight: FontWeight.bold)),
        Expanded(child: Text(value, maxLines: 2, overflow: TextOverflow.ellipsis)),
      ],
    ),
  );
}

class _JobHistory extends State<JobHistory> {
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

    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();

      String url = "$ip/job_history_all";
      var data = await http.post(Uri.parse(url), body: {'lid': lid});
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
  //   String lid = sh.getString('lid') ?? '';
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

  void navigateToEditPage(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditJobPage(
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
        ),
      ),
    );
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
        title: const Text("History", style: TextStyle(color: Colors.white)),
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
      body: WillPopScope(
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: sid_.length,
          itemBuilder: (context, index) {
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              child: ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                title: Text(
                  "Job #${sts_[index]} - ${status_[index]}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  "${datefrom_[index]} → ${dateto_[index]}",
                  style: TextStyle(color: Colors.grey[600]),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDetailRow("Job Description", jobdescription_[index]),
                        _buildDetailRow("Salary", date_[index]),
                        _buildDetailRow("No of Vacancies", time_[index]),
                        _buildDetailRow("Time From", sname_[index]),
                        _buildDetailRow("Time To", tname_[index]),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ],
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
