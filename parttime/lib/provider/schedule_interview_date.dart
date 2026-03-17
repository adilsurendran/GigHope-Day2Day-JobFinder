import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class InterviewSchedulePage extends StatefulWidget {
  final Function(String, String) onDateTimeSelected;

  const InterviewSchedulePage({super.key, required this.onDateTimeSelected});

  @override
  _InterviewSchedulePageState createState() => _InterviewSchedulePageState();
}

class _InterviewSchedulePageState extends State<InterviewSchedulePage> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  Future<void> _pickDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030, 12, 31),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  Future<void> _pickTime() async {
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() {
        selectedTime = time;
      });
    }
  }

  void _confirmSelection() {
    if (selectedDate == null || selectedTime == null) {
      Fluttertoast.showToast(msg: "Please select both date and time");
      return;
    }

    String formattedDate =
        "${selectedDate!.year}-${selectedDate!.month.toString().padLeft(2, '0')}-${selectedDate!.day.toString().padLeft(2, '0')}";
    String formattedTime =
        "${selectedTime!.hour.toString().padLeft(2, '0')}:${selectedTime!.minute.toString().padLeft(2, '0')}";

    widget.onDateTimeSelected(formattedDate, formattedTime);

    Navigator.pop(context); // Close the page
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Schedule Interview"),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Date Picker Button
              ElevatedButton(
                onPressed: _pickDate,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),

                  ),
                ),
                child: Text(
                  selectedDate == null
                      ? "Select Interview Date"
                      : "Selected Date: ${selectedDate!.year}-${selectedDate!.month}-${selectedDate!.day}",
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white, // Set text color to orange
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Time Picker Button
              ElevatedButton(
                onPressed: _pickTime,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  selectedTime == null
                      ? "Select Interview Time"
                      : "Selected Time: ${selectedTime!.format(context)}",
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white, // Set text color to orange
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Accept Button (Sends Date & Time)
              ElevatedButton(
                onPressed: () async {
                  if (selectedDate == null || selectedTime == null) {
                    Fluttertoast.showToast(msg: "Please select date & time");
                    return;
                  }

                  SharedPreferences sh = await SharedPreferences.getInstance();
                  String url = sh.getString('url') ?? "";
                  String lid = sh.getString('lid') ?? "";
                  String rid = sh.getString('rid') ?? "";


                  if (url.isEmpty || lid.isEmpty) {
                    Fluttertoast.showToast(msg: "Error: Missing shared preferences data");
                    return;
                  }
                  if (url.isEmpty || rid.isEmpty) {
                    Fluttertoast.showToast(msg: "Error: Missing shared preferences data");
                    return;
                  }

                  String formattedDate =
                      "${selectedDate!.year}-${selectedDate!.month.toString().padLeft(2, '0')}-${selectedDate!.day.toString().padLeft(2, '0')}";
                  String formattedTime =
                      "${selectedTime!.hour.toString().padLeft(2, '0')}:${selectedTime!.minute.toString().padLeft(2, '0')}";

                  await sh.setString('selectedDate', formattedDate);
                  await sh.setString('selectedTime', formattedTime);

                  final urls = Uri.parse('$url/assign_interview_details');

                  try {
                    final response = await http.post(urls, body: {
                      'lid': lid,
                      'rid': rid, // Replace with actual rid (request id)
                      'date': formattedDate,
                      'timeleft': formattedTime,
                    });

                    if (response.statusCode == 200) {
                      String status = jsonDecode(response.body)['status'];

                      if (status == 'ok') {
                        Fluttertoast.showToast(msg: 'Interview Scheduled Successfully');
                      } else {
                        Fluttertoast.showToast(msg: 'Error Scheduling Interview');
                      }
                    } else {
                      Fluttertoast.showToast(msg: 'Network Error');
                    }
                  } catch (e) {
                    Fluttertoast.showToast(msg: e.toString());
                  }
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange),
                child: const Text("Confirm"),
              ),

              const SizedBox(height: 30),

              // Confirm Button
              // ElevatedButton(
              //   onPressed: _confirmSelection,
              //   style: ElevatedButton.styleFrom(
              //     backgroundColor: Colors.green,
              //     padding: EdgeInsets.symmetric(vertical: 15, horizontal: 40),
              //     shape: RoundedRectangleBorder(
              //       borderRadius: BorderRadius.circular(10),
              //     ),
              //   ),
              //   child: Text(
              //     "Confirm",
              //     style: TextStyle(fontSize: 18, color: Colors.white),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}