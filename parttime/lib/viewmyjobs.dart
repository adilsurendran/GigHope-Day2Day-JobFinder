import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';
import 'package:parttime/homedemo.dart'; // Ensure this import is correct for your HomePage
import 'package:parttime/edit_jobpost.dart'; // Ensure this import is correct for your EditJobPage
import 'package:parttime/provider/viewacceptedjobs_short.dart';
import 'package:shared_preferences/shared_preferences.dart';

class viewsts extends StatefulWidget {
  const viewsts({super.key, required this.title});

  final String title;

  @override
  State<viewsts> createState() => _viewsts();
}

Widget _buildInfoRow(IconData icon, String label, String value, {bool isLongText = false}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      crossAxisAlignment: isLongText ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.orange.shade900, size: 20),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            value,
            maxLines: isLongText ? 3 : 1,
            overflow: isLongText ? TextOverflow.ellipsis : TextOverflow.clip,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ),
      ],
    ),
  );
}

// Function to create action buttons (Edit, Delete)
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



class _viewsts extends State<viewsts> {
  String? _selectedOption;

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

      String url = "$ip/viewjob";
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

  // Function to delete the job post
  Future<void> deleteJobPost(int index) async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url') ?? '';
    final urls = Uri.parse("$url/delete_jobpost");

    try {
      final response = await http.post(urls, body: {
        'id': sid_[index],
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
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

        body: WillPopScope(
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
                      _buildInfoRow(Icons.info, "Status:", status_[index]),
                      const Divider(),
                      _buildInfoRow(Icons.description, "Job Description:", jobdescription_[index], isLongText: true),
                      const Divider(),
                      _buildInfoRow(Icons.monetization_on, "Salary:", date_[index]),
                      _buildInfoRow(Icons.location_on, "No of vaccancy:", time_[index]),
                      _buildInfoRow(Icons.map, "Job Number:", sts_[index]),
                      _buildInfoRow(Icons.access_time, "Time from:", sname_[index]),
                      _buildInfoRow(Icons.access_time_filled, "Time to:", tname_[index]),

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

// Function to create row with icon and text

    );
  }
}
