import 'dart:convert';


import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';



// class feedback extends StatefulWidget {
//   @override
//   _feedbackState createState() => _feedbackState();
// }
//
// class _feedbackState extends State<feedback> {
// // Lists to store feedbacks and their replies
//   List<String> feedbacks = [];
//   List<String> replies = [];
//
//
//   List<String> ccid_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> reply_ = <String>[];
//
//   List<String> feedback_ = <String>[];
//   _feedbackState(){
//     load();
//   }
//   Future<void> load() async {
//     List<String> ccid = <String>[];
//     List<String> date = <String>[];
//     List<String> reply = <String>[];
//     List<String> feedback = <String>[];
//
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String lid = pref.getString("lid").toString();
//       String ip = pref.getString("url").toString();
//       // String lid= pref.getString("lid").toString();
//
//       String url = ip + "viewfeedback";
//       print(url);
//       var data = await http.post(Uri.parse(url), body: {
//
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
//         reply.add(arr[i]['uname'].toString());
//         feedback.add(arr[i]['feedback'].toString());
//       }
//       setState(() {
//         ccid_ = ccid;
//         date_ = date;
//         reply_ = reply;
//         feedback_ = feedback;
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
//         title: Text("feedbacks"),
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
//                                     child: Row(children: [Text("feedback")])),
//                                 Flexible(flex: 3,
//                                     fit: FlexFit.loose,
//                                     child: Row(
//                                         children: [Text(feedback_[index])])),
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
// // Navigate to the New feedback page when the button is pressed
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => NewfeedbackPage(),
//             ),
//           ).then((newfeedback) {
// // Add the new feedback to the list (if provided)
//             if (newfeedback != null) {
//               setState(() {
//                 feedbacks.add(newfeedback);
//                 replies.add("Admin Reply for New feedback");
//               });
//             }
//           });
//         },
//         child: Icon(Icons.add),
//       ),
//     );
//   }
// }

// class NewfeedbackPage extends StatefulWidget {
//   @override
//   _NewfeedbackPageState createState() => _NewfeedbackPageState();
// }
//
// class _NewfeedbackPageState extends State<NewfeedbackPage> {
//   final TextEditingController _feedbackController = TextEditingController();
//
//   @override
//   void dispose() {
//     _feedbackController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Write a New feedback"),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             TextField(
//               controller: _feedbackController,
//               decoration: InputDecoration(
//                 hintText: "Enter your feedback...",
//               ),
//             ),
//             ElevatedButton(
//               onPressed: () async {
//                 final sh = await SharedPreferences.getInstance();
//                 String feedback = _feedbackController.text.toString();
//                 String rating = _ratingController.text.toString();
//                 // String Passwd=passwordController.text.toString();
//                 String url = sh.getString("url").toString();
//                 String lid = sh.getString("lid").toString();
//                 String sid = sh.getString("sid").toString();
//                 print("okkkkkkkkkkkkkkkkk");
//                 var data = await http.post(
//                     Uri.parse(url + "sendfeedback"),
//                     body: {'feedback': feedback,
//                       'lid': lid,
//                       'sid': sid,
//                       'rating': rating,
//
//                     });
//                 var jasondata = json.decode(data.body);
//                 String status = jasondata['task'].toString();
//                 if (status == "ok") {
//
//                 }
//                 else {
//                   print("error");
//                 }
//               },
//               child: Text("Submit feedback"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class NewFeedbackPage extends StatefulWidget {
  const NewFeedbackPage({super.key});

  @override
  _NewFeedbackPageState createState() => _NewFeedbackPageState();
}

class _NewFeedbackPageState extends State<NewFeedbackPage> {
  final TextEditingController _feedbackController = TextEditingController();
  double _rating = 0.0; // Default rating

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  Future<void> _submitFeedback() async {
    final sh = await SharedPreferences.getInstance();
    String feedback = _feedbackController.text.trim();
    String url = sh.getString("url") ?? "";
    String lid = sh.getString("lid") ?? "";
    String sid = sh.getString("sid") ?? "";

    if (feedback.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter your feedback")),
      );
      return;
    }

    try {
      var response = await http.post(
        Uri.parse("$url/sent_feedback"),
        body: {
          'feedback': feedback,
          'lid': lid,
          'sid': sid,
          'rating': _rating.toString(),
        },
      );

      var jsonData = json.decode(response.body);
      if (jsonData['task'] == "ok") {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Feedback submitted successfully!")),
        );
        Navigator.pop(context); // Go back after submission
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to submit feedback")),
        );
      }
    } catch (e) {
      print("Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("An error occurred, please try again")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Write a Feedback"),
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
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              controller: _feedbackController,
              decoration: const InputDecoration(
                hintText: "Enter your feedback...",
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            const Text("Rate your experience:"),
            RatingBar.builder(
              initialRating: _rating,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
              itemBuilder: (context, _) => const Icon(
                Icons.star,
                color: Colors.amber,
              ),
              onRatingUpdate: (rating) {
                setState(() {
                  _rating = rating;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitFeedback,
              child: const Text("Submit Feedback"),
            ),
          ],
        ),
      ),
    );
  }
}
