import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ProviderFeedbackPage extends StatefulWidget {
  const ProviderFeedbackPage({super.key});

  @override
  _ProviderFeedbackPageState createState() => _ProviderFeedbackPageState();
}

class _ProviderFeedbackPageState extends State<ProviderFeedbackPage> {
  final TextEditingController _feedbackController = TextEditingController();

  Future<void> _submitFeedback() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? url = prefs.getString("url");
    String? loginId = prefs.getString("lid");

    if (url == null || loginId == null) {
      Fluttertoast.showToast(msg: "Error: Missing user data");
      return;
    }

    var response = await http.post(
      Uri.parse("$url/submit_app_feedback"),
      body: {
        'login_id': loginId,
        'feedback': _feedbackController.text.trim(),
        'type': 'Job Provider',  // Hardcoded for providers
      },
    );

    if (response.statusCode == 200) {
      Fluttertoast.showToast(msg: "Feedback submitted successfully");
      _feedbackController.clear();
    } else {
      Fluttertoast.showToast(msg: "Error submitting feedback");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("App feedback", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _feedbackController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: "Write your feedback...",
                border: OutlineInputBorder(),
              ),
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
