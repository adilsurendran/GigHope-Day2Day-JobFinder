import 'dart:convert';


import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../homedemo.dart';


class provider_complaint extends StatefulWidget {
  const provider_complaint({super.key});

  @override
  _provider_complaintState createState() => _provider_complaintState();
}

class _provider_complaintState extends State<provider_complaint> {
// Lists to store provider_complaints and their replies
  List<String> provider_complaints = [];
  List<String> replies = [];
  List<String> ccid_ = <String>[];
  List<String> date_ = <String>[];
  List<String> reply_ = <String>[];
  List<String> user_ = <String>[];
  List<String> provider_complaint_ = <String>[];
  _provider_complaintState(){
    load();
  }
  Future<void> load() async {
    List<String> ccid = <String>[];
    List<String> date = <String>[];
    List<String> reply = <String>[];
    List<String> user = <String>[];
    List<String> providerComplaint = <String>[];


    try {
      final pref = await SharedPreferences.getInstance();
      String lid = pref.getString("lid").toString();
      String requestId = pref.getString("request_id").toString();
      String ip = pref.getString("url").toString();

      String url = "$ip/view_complaint_reply";
      print(url);
      var data = await http.post(Uri.parse(url), body: {
         'lid':lid,
         'request_id':requestId,
        // 'sid':sid
      });

      var jsondata = json.decode(data.body);
      String status = jsondata['status'];

      var arr = jsondata["data"];

      print(arr);

      print(arr.length);

      // List<String> schid_ = <String>[];
      // List<String> date_ = <String>[];
      // List<String> type_ = <String>[];

      for (int i = 0; i < arr.length; i++) {
        ccid.add(arr[i]['id'].toString());
        date.add(arr[i]['date'].toString());
        user.add(arr[i]['user'].toString());
        reply.add(arr[i]['reply'].toString());
        providerComplaint.add(arr[i]['complaint'].toString());
      }
      setState(() {
        ccid_ = ccid;
        date_ = date;
        reply_ = reply;
        user_ = user;
        provider_complaint_ = providerComplaint;
      });
      print(status);
    } catch (e) {
      print("Error ------------------- $e");
      //there is error during converting file image to base64 encoding.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Send complaints"),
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
      ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: ccid_.length,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 5,
              shadowColor: Colors.grey.withOpacity(0.3),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date Row
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 18, color: Colors.blueGrey),
                        const SizedBox(width: 8),
                        Text(
                          date_[index],
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ),
                    const Divider(),

                    // Seeker Name
                    Row(
                      children: [
                        const Icon(Icons.person, size: 18, color: Colors.orange),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            user_[index],
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                    const Divider(),

                    // Complaint
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.warning_amber_rounded, size: 18, color: Colors.redAccent),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            provider_complaint_[index],
                            style: const TextStyle(fontSize: 15, color: Colors.black87),
                          ),
                        ),
                      ],
                    ),
                    const Divider(),

                    // Reply
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.message, size: 18, color: Colors.green),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            reply_[index],
                            style: TextStyle(fontSize: 15, color: Colors.green[700], fontWeight: FontWeight.bold),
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
        onPressed: () {
// Navigate to the New provider_complaint page when the button is pressed
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const Newprovider_complaintPage(),
            ),
          ).then((newproviderComplaint) {
// Add the new provider_complaint to the list (if provided)
            if (newproviderComplaint != null) {
              setState(() {
                provider_complaints.add(newproviderComplaint);
                replies.add("Admin Reply for New provider_complaint");
              });
            }
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class Newprovider_complaintPage extends StatefulWidget {
  const Newprovider_complaintPage({super.key});

  @override
  _Newprovider_complaintPageState createState() => _Newprovider_complaintPageState();
}

class _Newprovider_complaintPageState extends State<Newprovider_complaintPage> {
  final TextEditingController _provider_complaintController = TextEditingController();

  @override
  void dispose() {
    _provider_complaintController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Write a New provider_complaint"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _provider_complaintController,
              decoration: const InputDecoration(
                hintText: "Enter your provider_complaint...",
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                final sh = await SharedPreferences.getInstance();
                String complaint = _provider_complaintController.text.toString();
                // String Passwd=passwordController.text.toString();
                String url = sh.getString("url").toString();
                String lid = sh.getString("lid").toString();
                String requestId = sh.getString("request_id").toString();
                String sid = sh.getString("sid").toString();
                print("okkkkkkkkkkkkkkkkk");
                var data = await http.post(
                    Uri.parse("$url/sent_complaint"),
                    body: {'complaint': complaint,
                      'lid': lid,
                      'sid':sid,
                      'request_id':requestId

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
              child: const Text("Submit provider_complaint"),
            ),
          ],
        ),
      ),
    );
  }
}
