// import 'dart:convert';
//
//
// import 'package:flutter/material.dart';
//
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../homedemo.dart';
//
//
// class Send_complaints extends StatefulWidget {
//   @override
//   _Send_complaintsState createState() => _Send_complaintsState();
// }
//
// class _Send_complaintsState extends State<Send_complaints> {
// // Lists to store Send_complaintss and their replies
//   List<String> Send_complaintss = [];
//   List<String> replies = [];
//
//
//   List<String> ccid_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> reply_ = <String>[];
//   List<String> user_ = <String>[];
//
//   List<String> Send_complaints_ = <String>[];
//   _Send_complaintsState(){
//     load();
//   }
//   Future<void> load() async {
//     List<String> ccid = <String>[];
//     List<String> date = <String>[];
//     List<String> reply = <String>[];
//     List<String> user = <String>[];
//     List<String> Send_complaints = <String>[];
//
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String lid = pref.getString("lid").toString();
//       String sid = pref.getString("sid").toString();
//       String ip = pref.getString("url").toString();
//       // String lid= pref.getString("lid").toString();
//
//       String url = ip + "/view_complaint_reply_seeker";
//       print(url);
//       var data = await http.post(Uri.parse(url), body: {
//         'lid':lid,
//         'sid':sid
//       });
//
//       var jsondata = json.decode(data.body);
//       String status = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       print(arr);
//
//       print(arr.length);
//
//       // List<String> schid_ = <String>[];
//       // List<String> date_ = <String>[];
//       // List<String> type_ = <String>[];
//
//       for (int i = 0; i < arr.length; i++) {
//         ccid.add(arr[i]['id'].toString());
//         date.add(arr[i]['date'].toString());
//         user.add(arr[i]['provider'].toString());
//         reply.add(arr[i]['reply'].toString());
//         Send_complaints.add(arr[i]['complaint'].toString());
//       }
//       setState(() {
//         ccid_ = ccid;
//         date_ = date;
//         reply_ = reply;
//         user_ = user;
//         Send_complaints_ = Send_complaints;
//       });
//       print(status);
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//       //there is error during converting file image to base64 encoding.
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Send complaints"),
//       ),
//       body: ListView.builder(
//         physics: BouncingScrollPhysics(),
//         // padding: EdgeInsets.all(5.0),
//         // shrinkWrap: true,
//         itemCount: ccid_.length,
//         itemBuilder: (BuildContext context, int index) {
//           return ListTile(
//               onTap: () {
//
//
//               },
//               title: Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child: Column(
//                   children: [
//
//
//                     Container(
//                       width: MediaQuery
//                           .of(context)
//                           .size
//                           .width,
//                       height: 200,
//                       child: Card(
//                         clipBehavior: Clip.antiAliasWithSaveLayer,
//                         child: Column(
//                           children: [
//
//                             SizedBox(height: 16,),
//                             Row(
//
//                               children: [
//                                 SizedBox(
//                                   width: 10,
//                                 ),
//
//                                 Flexible(flex: 2,
//                                     fit: FlexFit.loose,
//                                     child: Row(children: [Text(" Date")])),
//                                 Flexible(flex: 3,
//                                     fit: FlexFit.loose,
//                                     child: Row(children: [Text(date_[index])])),
//
//                                 // Text("Place"),
//                                 // Text(place_[index])
//                               ],
//                             ),
//
//                             SizedBox(height: 16,),
//                             Row(
//
//                               children: [
//                                 SizedBox(
//                                   width: 10,
//                                 ),
//
//                                 Flexible(flex: 3,
//                                     fit: FlexFit.loose,
//                                     child: Row(children: [Text("Name of the provider")])),
//                                 Flexible(flex: 3,
//                                     fit: FlexFit.loose,
//                                     child: Row(
//                                         children: [Text(user_[index])])),
//
//                                 // Text("Place"),
//                                 // Text(place_[index])
//                               ],
//                             ),
//
//                             SizedBox(height: 16,),
//                             Row(
//
//                               children: [
//                                 SizedBox(
//                                   width: 10,
//                                 ),
//
//                                 Flexible(flex: 2,
//                                     fit: FlexFit.loose,
//                                     child: Row(children: [Text("Your complaint")])),
//                                 Flexible(flex: 3,
//                                     fit: FlexFit.loose,
//                                     child: Row(
//                                         children: [Text(Send_complaints_[index])])),
//
//                                 // Text("Place"),
//                                 // Text(place_[index])
//                               ],
//                             ),
//                             SizedBox(height: 16,), Row(
//
//                               children: [
//                                 SizedBox(
//                                   width: 10,
//                                 ),
//
//                                 Flexible(flex: 2,
//                                     fit: FlexFit.loose,
//                                     child: Row(children: [Text("Reply")])),
//                                 Flexible(flex: 3,
//                                     fit: FlexFit.loose,
//                                     child: Row(
//                                         children: [Text(reply_[index])])),
//
//                                 // Text("Place"),
//                                 // Text(place_[index])
//                               ],
//                             ),
//
//
//                           ],
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10.0),
//                         ),
//                         elevation: 5,
//                         margin: EdgeInsets.all(10),
//                       ),
//                     ),
//
//
//                   ],
//                 ),
//               )
//
//
//           );
//         },
//
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
// // Navigate to the New Send_complaints page when the button is pressed
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => NewSend_complaintsPage(),
//             ),
//           ).then((newSend_complaints) {
// // Add the new Send_complaints to the list (if provided)
//             if (newSend_complaints != null) {
//               setState(() {
//                 Send_complaintss.add(newSend_complaints);
//                 replies.add("Admin Reply for New Send_complaints");
//               });
//             }
//           });
//         },
//         child: Icon(Icons.add),
//       ),
//     );
//   }
// }
//
// class NewSend_complaintsPage extends StatefulWidget {
//   @override
//   _NewSend_complaintsPageState createState() => _NewSend_complaintsPageState();
// }
//
// class _NewSend_complaintsPageState extends State<NewSend_complaintsPage> {
//   final TextEditingController _Send_complaintsController = TextEditingController();
//
//   @override
//   void dispose() {
//     _Send_complaintsController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Write a New Send_complaints"),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             TextField(
//               controller: _Send_complaintsController,
//               decoration: InputDecoration(
//                 hintText: "Enter your Send_complaints...",
//               ),
//             ),
//             ElevatedButton(
//               onPressed: () async {
//                 final sh = await SharedPreferences.getInstance();
//                 String complaint = _Send_complaintsController.text.toString();
//                 // String Passwd=passwordController.text.toString();
//                 String url = sh.getString("url").toString();
//                 String lid = sh.getString("lid").toString();
//                 String sid = sh.getString("sid").toString();
//                 print("okkkkkkkkkkkkkkkkk");
//                 var data = await http.post(
//                     Uri.parse(url + "/sent_complaint_seeker"),
//                     body: {
//                       'complaint': complaint,
//                       'lid': lid,
//                       'sid': sid,
//                       'type': 'shortterm' // Ensure the type is sent
//                     });
//
//                 var jasondata = json.decode(data.body);
//                 String status = jasondata['status'].toString();
//                 if (status == "ok") {
//                   Navigator.push(context,
//                       MaterialPageRoute(builder: (context) => HomePage()));
//                 }
//                 else {
//                   print("error");
//                 }
//               },
//               child: Text("Submit Send_complaints"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../homedemo.dart';

class Send_complaints extends StatefulWidget {
  const Send_complaints({super.key});

  @override
  _Send_complaintsState createState() => _Send_complaintsState();
}

class _Send_complaintsState extends State<Send_complaints> {
  List<dynamic> complaints = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadComplaints();
  }

  Future<void> loadComplaints() async {
    final prefs = await SharedPreferences.getInstance();
    String lid = prefs.getString("lid") ?? "";
    String sid = prefs.getString("sid") ?? "";
    String ip = prefs.getString("url") ?? "";
    if (ip.isEmpty || lid.isEmpty || sid.isEmpty) {
      setState(() => isLoading = false);
      return;
    }
    String url = "$ip/view_complaint_reply_seeker";
    try {
      var response = await http.post(Uri.parse(url), body: {
        'lid': lid,
        'sid': sid,
      });
      var jsonData = json.decode(response.body);
      if (jsonData['status'] == "ok") {
        setState(() {
          complaints = jsonData["data"];
          isLoading = false;
        });
      }
    } catch (e) {
      print("Error loading complaints: $e");
      setState(() => isLoading = false);
    }
  }

  Widget buildComplaintCard(dynamic complaint) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Provider Name at the Top
            Text(
              "Provider: ${complaint['provider']}",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),

            // Complaint Text
            Text(
              "Complaint: ${complaint['complaint']}",
              style: const TextStyle(fontSize: 15, color: Colors.black87),
            ),
            const SizedBox(height: 8),

            // Date below the complaint
            Text(
              complaint['date'],
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
            const Divider(height: 20, thickness: 1),

            // Reply Section
            const Text(
              "Reply:",
              style: TextStyle(
                  fontSize: 14, fontWeight: FontWeight.w600, color: Colors.blueGrey),
            ),
            const SizedBox(height: 4),
            Text(
              complaint['reply'],
              style: const TextStyle(fontSize: 15, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complaints & Replies"),
        backgroundColor: Colors.blue,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : complaints.isEmpty
          ? const Center(child: Text("No complaints found."))
          : RefreshIndicator(
        onRefresh: loadComplaints,
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: complaints.length,
          itemBuilder: (context, index) {
            return buildComplaintCard(complaints[index]);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const NewSend_complaintsPage(),
            ),
          ).then((value) {
            if (value != null) {
              loadComplaints(); // Refresh complaints after adding a new one.
            }
          });
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add,),

      ),
    );
  }
}

class NewSend_complaintsPage extends StatefulWidget {
  const NewSend_complaintsPage({super.key});

  @override
  _NewSend_complaintsPageState createState() => _NewSend_complaintsPageState();
}

class _NewSend_complaintsPageState extends State<NewSend_complaintsPage> {
  final TextEditingController _complaintController = TextEditingController();
  bool isSubmitting = false;

  @override
  void dispose() {
    _complaintController.dispose();
    super.dispose();
  }

  Future<void> submitComplaint() async {
    final prefs = await SharedPreferences.getInstance();
    String complaint = _complaintController.text.trim();
    if (complaint.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a complaint.")),
      );
      return;
    }
    String url = prefs.getString("url") ?? "";
    String lid = prefs.getString("lid") ?? "";
    String sid = prefs.getString("sid") ?? "";
    if (url.isEmpty || lid.isEmpty || sid.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Missing configuration.")),
      );
      return;
    }
    setState(() {
      isSubmitting = true;
    });
    var response = await http.post(Uri.parse("$url/sent_complaint_seeker"), body: {
      'complaint': complaint,
      'lid': lid,
      'sid': sid,
      'type': 'shortterm', // Ensure the type is sent
    });
    var jsonData = json.decode(response.body);
    setState(() {
      isSubmitting = false;
    });
    if (jsonData['status'] == "ok") {
      Navigator.pop(context, complaint);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error submitting complaint.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("New Complaint"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _complaintController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: "Enter your complaint here...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            isSubmitting
                ? const CircularProgressIndicator()
                : ElevatedButton(
              onPressed: submitComplaint,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // Set button color to blue
                foregroundColor: Colors.white, // Set text color to white
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12), // Adjust padding
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold), // Text styling
              ),
              child: const Text("Submit Complaint"),
            ),

          ],
        ),
      ),
    );
  }
}
