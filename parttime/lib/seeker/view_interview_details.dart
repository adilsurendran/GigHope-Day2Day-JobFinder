// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// class InterviewDetailsPage extends StatefulWidget {
//   @override
//   _InterviewDetailsPageState createState() => _InterviewDetailsPageState();
// }
//
// class _InterviewDetailsPageState extends State<InterviewDetailsPage> {
//   List<Map<String, dynamic>> interviews = [];
//
//   @override
//   void initState() {
//     super.initState();
//     fetchInterviewDetails();
//   }
//
//   Future<void> fetchInterviewDetails() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url') ?? "";
//     String lid = sh.getString('lid') ?? "";
//
//     if (url.isEmpty || lid.isEmpty) {
//       Fluttertoast.showToast(msg: "Error: Missing shared preferences data");
//       return;
//     }
//
//     final Uri apiUrl = Uri.parse('$url/view_interview_details');
//
//     try {
//       final response = await http.post(apiUrl, body: {'lid': lid});
//
//       if (response.statusCode == 200) {
//         var data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             interviews = List<Map<String, dynamic>>.from(data['interviews']);
//           });
//         } else {
//           Fluttertoast.showToast(msg: "No interview details found");
//         }
//       } else {
//         Fluttertoast.showToast(msg: "Network Error");
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Interview Details"), backgroundColor: Colors.deepPurple),
//       body: interviews.isEmpty
//           ? Center(child: Text("No interview scheduled"))
//           : ListView.builder(
//         padding: EdgeInsets.all(20),
//         itemCount: interviews.length,
//         itemBuilder: (context, index) {
//           var interview = interviews[index];
//           return Card(
//             margin: EdgeInsets.symmetric(vertical: 10),
//             child: ListTile(
//               title: Text("Date: ${interview['date']}"),
//               subtitle: Text("Time: ${interview['timeleft']}"),
//               trailing: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text("Lat: ${interview['provider_name']}"),
//                   Text("Long: ${interview['provider_place']}"),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class InterviewDetailsPage extends StatefulWidget {
  const InterviewDetailsPage({super.key});

  @override
  _InterviewDetailsPageState createState() => _InterviewDetailsPageState();
}

class _InterviewDetailsPageState extends State<InterviewDetailsPage> {
  List<Map<String, dynamic>> interviews = [];

  @override
  void initState() {
    super.initState();
    fetchInterviewDetails();
  }

  Future<void> fetchInterviewDetails() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url') ?? "";
    String lid = sh.getString('lid') ?? "";

    if (url.isEmpty || lid.isEmpty) {
      Fluttertoast.showToast(msg: "Error: Missing shared preferences data");
      return;
    }

    final Uri apiUrl = Uri.parse('$url/view_interview_details');

    try {
      final response = await http.post(apiUrl, body: {'lid': lid});

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        if (data['status'] == 'ok') {
          setState(() {
            interviews = List<Map<String, dynamic>>.from(data['data']); // ✅ Fixed key
          });
        } else {
          Fluttertoast.showToast(msg: "No interview details found");
        }
      } else {
        Fluttertoast.showToast(msg: "Network Error");
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: ${e.toString()}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Interview Details"), backgroundColor: Colors.blue),
      body: interviews.isEmpty
          ? const Center(child: Text("No interview scheduled"))
          : ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: interviews.length,
        itemBuilder: (context, index) {
          var interview = interviews[index];
          return Card(
            elevation: 5,
            margin: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.business, color: Colors.blue),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          "Provider: ${interview['provider_name']}",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.red),
                      const SizedBox(width: 8),
                      Text(
                        "Place: ${interview['provider_place']}",
                        style: const TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.date_range, color: Colors.green),
                      const SizedBox(width: 8),
                      Text(
                        "Date: ${interview['date']}",
                        style: const TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.timer, color: Colors.orange),
                      const SizedBox(width: 8),
                      Text(
                        "Time Left: ${interview['timeleft']}",
                        style: const TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      )

    );
  }
}
