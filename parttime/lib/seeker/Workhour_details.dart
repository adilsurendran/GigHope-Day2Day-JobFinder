import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';


class WorkHoursPage extends StatefulWidget {
  final String jobSeekerId; // Pass job seeker ID dynamically

  const WorkHoursPage({Key? key, required this.jobSeekerId}) : super(key: key);

  @override
  _WorkHoursPageState createState() => _WorkHoursPageState();
}

class _WorkHoursPageState extends State<WorkHoursPage> {
  String totalHours = '0';
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    fetchTotalHours();
  }

  // Future<void> fetchTotalHours() async {
  //   SharedPreferences sh=await SharedPreferences.getInstance();
  //   String ip=sh.getString('url').toString();
  //   String seeker_id = widget.jobSeekerId;
  //   String Url = ip+'get_total_hours_worked_this_week';
  //   var data = await http.post(Uri.parse(Url), body: {'lid': seeker_id});
  //
  //   try {
  //     final response = await http.get(url);
  //
  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       setState(() {
  //         totalHours = data['total_hours'] ?? 0;
  //         isLoading = false;
  //       });
  //     } else {
  //       setState(() {
  //         errorMessage = "Failed to fetch data";
  //         isLoading = false;
  //       });
  //     }
  //   } catch (error) {
  //     setState(() {
  //       errorMessage = "Error: $error";
  //       isLoading = false;
  //     });
  //   }
  // }

  Future<void> fetchTotalHours() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String ip = sh.getString('url') ?? ''; // Avoid .toString(), use null safety
    String seekerId = widget.jobSeekerId;
    String url = '$ip/get_total_hours_worked_this_week'; // Correct URL

    try {
      var response = await http.post(Uri.parse(url), body: {'seekerId':seekerId}); // POST request

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        setState(() {
          totalHours = data['total_hours'] ?? '0'; // Handle null value
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = "Failed to fetch data";
          isLoading = false;
        });
      }
    } catch (error) {
      setState(() {
        errorMessage = "Error: $error";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Total Work Hours'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : errorMessage.isNotEmpty
            ? Text(errorMessage, style: const TextStyle(color: Colors.red))
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.timer, size: 80, color: Colors.blue),
            const SizedBox(height: 20),
            const Text(
              'Total Hours Worked This Week:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              '$totalHours hours',
              style: const TextStyle(fontSize: 28, color: Colors.green, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
