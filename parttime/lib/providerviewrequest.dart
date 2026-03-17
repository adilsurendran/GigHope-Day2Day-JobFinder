import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class JobProviderRequestsPage extends StatefulWidget {
  final String requestType; // 'short' or 'long'

  const JobProviderRequestsPage({super.key, required this.requestType});

  @override
  _JobProviderRequestsPageState createState() => _JobProviderRequestsPageState();
}

class _JobProviderRequestsPageState extends State<JobProviderRequestsPage> {
  List<dynamic> requestData = [];
  bool isLoading = true;
  late String apiUrl;
  late String lid;

  @override
  void initState() {
    super.initState();
    loadPreferencesAndFetchData();
  }

  Future<void> loadPreferencesAndFetchData() async {
    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString(); // Get base URL
      lid = pref.getString("lid").toString(); // Get provider ID
      apiUrl = "$ip/view_short_long_home_search"; // Construct API endpoint

      await fetchRequests();
    } catch (e) {
      showError("Error loading preferences: $e");
    }
  }

  Future<void> fetchRequests() async {
    try {
      var response = await http.post(
        Uri.parse(apiUrl),
        body: {
          'lid': lid, // Provider ID from SharedPreferences
          'type': widget.requestType, // Use passed 'type' value (short or long)
        },
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);

        // Debugging log to inspect the response body
        print("Response Body: ${response.body}");

        if (jsonResponse['status'] == 'ok' || jsonResponse['status'] == 'okk') {
          setState(() {
            requestData = jsonResponse['data']; // Store the data received
            isLoading = false;
          });
        } else {
          showError("Error: ${jsonResponse['message'] ?? 'Unknown error'}");
        }
      } else {
        showError("Failed to load data. Status Code: ${response.statusCode}");
      }
    } catch (e) {
      showError("Error: $e");
    }
  }

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Requests'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: requestData.length,
        itemBuilder: (context, index) {
          var request = requestData[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: request['photo'] != null
                  ? Image.network(
                request['photo'],
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              )
                  : const Icon(Icons.person),
              title: Text(request['name'] ?? 'No Name'),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Email: ${request['email'] ?? 'N/A'}"),
                  Text("Place: ${request['place'] ?? 'N/A'}"),
                  if (widget.requestType == 'long') ...[
                    Text("Qualification: ${request['qualification'] ?? 'N/A'}"),
                    Text("Experience: ${request['experience'] ?? 'N/A'}"),
                  ],
                ],
              ),
              trailing: Text(request['status'] ?? 'N/A'),
            ),
          );
        },
      ),
    );
  }
}
