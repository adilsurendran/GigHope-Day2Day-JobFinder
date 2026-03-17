import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';
import 'package:parttime/homedemo.dart'; // Ensure this import is correct for your HomePage
import 'package:parttime/edit_jobpost.dart'; // Ensure this import is correct for your EditJobPage
import 'package:parttime/provider/schedule_interview_date.dart';
import 'package:parttime/seeker/HomeSeeker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class viewjobrequestfromuserlongtrem extends StatefulWidget {
  const viewjobrequestfromuserlongtrem({super.key, required this.title});

  final String title;

  @override
  State<viewjobrequestfromuserlongtrem> createState() => _viewjobrequestfromuserlongtrem();
}

Widget _buildInfoRow(String title, String value, {int maxLines = 1}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0),
    child: Row(
      children: [
        Text("$title: ", style: const TextStyle(fontWeight: FontWeight.bold)),
        Expanded(
          child: Text(
            value,
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: Colors.grey[800]),
          ),
        ),
      ],
    ),
  );
}

class _viewjobrequestfromuserlongtrem extends State<viewjobrequestfromuserlongtrem> {
  List<String> sid_ = <String>[];
  List<String> sname_ = <String>[];
  List<String> tname_ = <String>[];
  List<String> date_ = <String>[];
  List<String> time_ = <String>[];
  List<String> experience_ = <String>[];
  List<String> qualification_ = <String>[];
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
    List<String> experience = <String>[];
    List<String> qualification = <String>[];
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

      String url = "$ip/view_long_jobrequestfromuser";
      var data = await http.post(Uri.parse(url), body: {'id': lid});
      var jsondata = json.decode(data.body);
      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        sid.add(arr[i]['id'].toString());
        jobdescription.add(arr[i]['jobdescription'].toString());
        sname.add(arr[i]['jobtimefrom'].toString());
        tname.add(arr[i]['jobtimeto'].toString());
        date.add(arr[i]['salary'].toString());
        time.add(arr[i]['lattitude'].toString());
        status.add(arr[i]['status'].toString());
        experience.add(arr[i]['experience']?.toString() ?? '');
        qualification.add(arr[i]['qualification']?.toString() ?? '');
        datefrom.add(arr[i]['datefrom'].toString());
        dateto.add(arr[i]['dateto'].toString());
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
        experience_ = experience;
        qualification_ = qualification;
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

      String url = "$ip/cancel_request_long";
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
          qualification_.removeAt(index);
          experience_.removeAt(index);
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
        title: const Text("Request for Longterm", style: TextStyle(color: Colors.white)),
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
            Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
            return true;
          },
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: sid_.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                child: Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Image Row
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: Image.network(
                                plogo_[index],
                                height: 60,
                                width: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => const Icon(Icons.error, size: 60),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                pname_[index],
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        const Divider(thickness: 1, height: 20),

                        // Information Rows
                        _buildInfoRow("From Date", datefrom_[index]),
                        _buildInfoRow("To Date", dateto_[index]),
                        _buildInfoRow("Status", status_[index]),
                        _buildInfoRow("Email", jobdescription_[index], maxLines: 3),
                        _buildInfoRow("Age", date_[index]),
                        _buildInfoRow("Place", time_[index]),
                        _buildInfoRow("Time From", sname_[index]),
                        _buildInfoRow("Time To", tname_[index]),
                        _buildInfoRow("Experience", experience_[index]),
                        _buildInfoRow("Qualification", qualification_[index]),

                        const SizedBox(height: 12),

                        // Action Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ElevatedButton(
                              onPressed: () async {
                                SharedPreferences sh = await SharedPreferences.getInstance();
                                String url = sh.getString('url').toString();
                                String lid = sh.getString('lid').toString();
                                String pid = sid_[index].toString();

                                final urls = Uri.parse('$url/accept_request_long');

                                try {
                                  final response = await http.post(urls, body: {'lid': lid, 'id': pid});

                                  if (response.statusCode == 200) {
                                    String status = jsonDecode(response.body)['status'];

                                    if (status == 'ok') {
                                      Fluttertoast.showToast(msg: 'Accepted');
                                      String lid = sid_[index].toString();
                                      sh.setString("rid", lid);

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => InterviewSchedulePage(
                                            onDateTimeSelected: (selectedDate, selectedTime) {
                                              Fluttertoast.showToast(
                                                  msg: "Interview on $selectedDate at $selectedTime");
                                            },
                                          ),
                                        ),
                                      );
                                    } else {
                                      Fluttertoast.showToast(msg: 'Already Exists...!');
                                    }
                                  } else {
                                    Fluttertoast.showToast(msg: 'Network Error');
                                  }
                                } catch (e) {
                                  Fluttertoast.showToast(msg: e.toString());
                                }
                              },
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                              child: const Text("Accept"),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                cancelRequest(context, sid_[index], index);
                              },
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                              child: const Text("Cancel"),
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
        ),



    );
  }
}
