import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class SeekerSalaryDetails extends StatefulWidget {
  const SeekerSalaryDetails({super.key});

  @override
  _SeekerSalaryDetailsState createState() => _SeekerSalaryDetailsState();
}

class _SeekerSalaryDetailsState extends State<SeekerSalaryDetails> {
  List<dynamic> salaryDetails = [];

  @override
  void initState() {
    super.initState();
    fetchSalaryDetails();
  }

  Future<void> fetchSalaryDetails() async {
    final prefs = await SharedPreferences.getInstance();
    String lid = prefs.getString("lid") ?? "";
    String ip = prefs.getString("url") ?? "";

    if (lid.isEmpty || ip.isEmpty) {
      print("Missing user credentials");
      return;
    }

    String url = "$ip/seeker_view_salary_details";
    print("Fetching from: $url");

    try {
      var response = await http.post(
        Uri.parse(url),
        body: {'lid': lid},
      );

      var jsonData = json.decode(response.body);
      if (jsonData['status'] == 'ok') {
        setState(() {
          salaryDetails = jsonData['data'];
        });
      } else {
        print("Error fetching data");
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Long-Term Posts", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue, // Changed to blue
      ),

      body: salaryDetails.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: salaryDetails.length,
        itemBuilder: (context, index) {
          var salary = salaryDetails[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Job Vacancy: ${salary['Job_Vaccancy']}",
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  Text("Provider: ${salary['provider']}",
                      style: TextStyle(color: Colors.grey[700])),
                  const SizedBox(height: 5),
                  Text("Transaction Details: ${salary['transactiondetails']}",
                      style: const TextStyle(color: Colors.blue)),
                  const SizedBox(height: 5),
                  Text("Total Amount Received: \$${salary['totalamtrecieved']}",
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
