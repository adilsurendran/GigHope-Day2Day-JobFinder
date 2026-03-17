import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../homedemo.dart';

class Send_complaints_long extends StatefulWidget {
  const Send_complaints_long({super.key});

  @override
  _Send_complaints_longState createState() => _Send_complaints_longState();
}

class _Send_complaints_longState extends State<Send_complaints_long> {
  List<String> ccid_ = [];
  List<String> date_ = [];
  List<String> reply_ = [];
  List<String> user_ = [];
  List<String> Send_complaints_long_ = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    List<String> ccid = [];
    List<String> date = [];
    List<String> reply = [];
    List<String> user = [];
    List<String> sendComplaintsLong = [];

    try {
      final pref = await SharedPreferences.getInstance();
      String? lid = pref.getString("lid");
      String? sid = pref.getString("sid");
      String? ip = pref.getString("url");

      if (lid == null || sid == null || ip == null) {
        print("Missing required SharedPreferences data");
        return;
      }

      String url = "$ip/view_complaint_reply_long";
      print("API URL: $url");

      var response = await http.post(
        Uri.parse(url),
        body: {
          'lid': lid,
          'request_id': sid,
        },
      );

      if (response.statusCode == 200) {
        var jsondata = json.decode(response.body);
        print("API Response: $jsondata");

        if (jsondata['status'] == 'ok' && jsondata['data'] != null) {
          var arr = jsondata["data"];

          if (arr.isNotEmpty) {
            for (var item in arr) {
              ccid.add(item['id'].toString());
              date.add(item['date'].toString());
              user.add(item['user'].toString());
              reply.add(item['reply'] ?? "No reply yet");
              sendComplaintsLong.add(item['complaint'].toString());
            }

            setState(() {
              ccid_ = ccid;
              date_ = date;
              reply_ = reply;
              user_ = user;
              Send_complaints_long_ = sendComplaintsLong;
            });
          } else {
            print("No complaints found.");
          }
        } else {
          print("Error: ${jsondata['message']}");
        }
      } else {
        print("Server Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching complaints: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Send Complaints"),
      ),
      body: ccid_.isEmpty
          ? const Center(child: Text("No complaints available"))
          : ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: ccid_.length,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              elevation: 5,
              margin: const EdgeInsets.all(10),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Date Row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Date: ", style: TextStyle(fontWeight: FontWeight.bold)),
                        Expanded(
                          child: Text(
                            date_[index],
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            softWrap: true,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    /// Name of Seeker
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Seeker Name: ", style: TextStyle(fontWeight: FontWeight.bold)),
                        Expanded(
                          child: Text(
                            user_[index],
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            softWrap: true,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    /// Complaint
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Your Complaint: ", style: TextStyle(fontWeight: FontWeight.bold)),
                        Expanded(
                          child: Text(
                            Send_complaints_long_[index],
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            softWrap: true,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    /// Reply
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Reply: ", style: TextStyle(fontWeight: FontWeight.bold)),
                        Expanded(
                          child: Text(
                            reply_[index],
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            softWrap: true,
                          ),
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
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Navigate to the new complaints page
          final newComplaint = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const NewSend_complaints_longPage(),
            ),
          );

          // Reload the complaints list if a new complaint was added
          if (newComplaint != null) {
            setState(() {
              load(); // Refresh the complaints list
            });
          }
        },
        child: const Icon(Icons.add),
      ),


    );
  }
}

class NewSend_complaints_longPage extends StatefulWidget {
  const NewSend_complaints_longPage({super.key});

  @override
  _NewSend_complaints_longPageState createState() => _NewSend_complaints_longPageState();
}

class _NewSend_complaints_longPageState extends State<NewSend_complaints_longPage> {
  final TextEditingController _Send_complaints_longController = TextEditingController();

  @override
  void dispose() {
    _Send_complaints_longController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Write a Complaint"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _Send_complaints_longController,
              decoration: const InputDecoration(
                hintText: "Enter your compalint",
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                final sh = await SharedPreferences.getInstance();
                String complaint = _Send_complaints_longController.text.toString();
                // String Passwd=passwordController.text.toString();
                String url = sh.getString("url").toString();
                String lid = sh.getString("lid").toString();
                String sid = sh.getString("sid").toString();
                String requestId = sh.getString("request_id").toString();
                print("okkkkkkkkkkkkkkkkk");
                var data = await http.post(
                    Uri.parse("$url/sent_complaint_long_new"),
                    body: {'complaint': complaint,
                      'lid': lid,
                      'sid':sid,
                      'request_id':requestId,

                    });
                var jasondata = json.decode(data.body);
                String status = jasondata['status'].toString();
                if (status == "ok") {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => const HomePage()));
                }
                else {
                  print("error");
                }
              },
              child: const Text("Submit "),
            ),
          ],
        ),
      ),
    );
  }
}



