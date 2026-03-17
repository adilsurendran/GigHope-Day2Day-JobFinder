


import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:parttime/viewmyjobs.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';

class EditJobPage extends StatefulWidget {
  // Constructor to receive job details from the previous page
  final String jobId;
  final String jobDescription;
  final String fromDate;
  final String toDate;
  final String status;
  final String salary;
  final String latitude;
  final String longitude;
  final String timeFrom;
  final String timeTo;


  const EditJobPage({
    Key? key,
    required this.jobId,
    required this.jobDescription,
    required this.fromDate,
    required this.toDate,
    required this.status,
    required this.salary,
    required this.latitude,
    required this.longitude,
    required this.timeFrom,
    required this.timeTo,
  }) : super(key: key);

  @override
  _EditJobPageState createState() => _EditJobPageState();
}

class _EditJobPageState extends State<EditJobPage> {
  // Controllers to handle the TextField inputs
  late TextEditingController _jobDescriptionController;
  late TextEditingController _fromDateController;
  late TextEditingController _toDateController;
  late TextEditingController _statusController;
  late TextEditingController _salaryController;
  late TextEditingController _latitudeController;
  late TextEditingController _longitudeController;
  late TextEditingController _timeFromController;
  late TextEditingController _timeToController;
  late String jobId;

  @override
  void initState() {
    super.initState();

    // Initialize the controllers with the current job details
    _jobDescriptionController = TextEditingController(text: widget.jobDescription);
    _fromDateController = TextEditingController(text: widget.fromDate);
    _toDateController = TextEditingController(text: widget.toDate);
    _statusController = TextEditingController(text: widget.status);
    _salaryController = TextEditingController(text: widget.salary);
    _latitudeController = TextEditingController(text: widget.latitude);
    _longitudeController = TextEditingController(text: widget.longitude);
    _timeFromController = TextEditingController(text: widget.timeFrom);
    _timeToController = TextEditingController(text: widget.timeTo);
    jobId = widget.jobId;

  }

  @override
  void dispose() {
    // Dispose the controllers when not needed
    _jobDescriptionController.dispose();
    _fromDateController.dispose();
    _toDateController.dispose();
    _statusController.dispose();
    _salaryController.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    _timeFromController.dispose();
    _timeToController.dispose();
    super.dispose();
  }

  // Function to save the edited job details (this could involve a backend call)
  void saveJobDetails() {
    // // Here you can handle the API call to save the edited job details
    // print('Saving job details:');
    // print('Job ID: ${widget.jobId}');
    // print('Job Description: ${_jobDescriptionController.text}');
    // print('From Date: ${_fromDateController.text}');
    // print('To Date: ${_toDateController.text}');
    // print('Status: ${_statusController.text}');
    // print('Salary: ${_salaryController.text}');
    // print('Latitude: ${_latitudeController.text}');
    // print('Longitude: ${_longitudeController.text}');
    // print('Time From: ${_timeFromController.text}');
    // print('Time To: ${_timeToController.text}');
    //
    // // Navigate back after saving
    // Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Job'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: saveJobDetails,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildTextField('Job Description', _jobDescriptionController),
            _buildTextField('From Date', _fromDateController),
            _buildTextField('To Date', _toDateController),
            _buildTextField('Status', _statusController),
            _buildTextField('Salary', _salaryController),
            _buildTextField('No of vaccancies', _latitudeController),
            _buildTextField('Jobnumber', _longitudeController),
            _buildTextField('Time From', _timeFromController),
            _buildTextField('Time To', _timeToController),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed:()  async {
            // if (_formKey.currentState?.validate() ?? false) {
            String jobdescription = _jobDescriptionController.text;
            String jobtimefrom = _timeFromController.text;
            String jobtimeto = _timeToController.text;


            String salary = _salaryController.text;
            String lattitude = _latitudeController.text;
            String longitude = _longitudeController.text;
            String datefrom = _fromDateController.text;
            String dateto = _toDateController.text;


            SharedPreferences sh = await SharedPreferences.getInstance();
            String url = sh.getString('url') ?? '';
            String lid = sh.getString('lid') ?? '';
            final urls = Uri.parse("$url/edit_jobpost");

            try {
            final response = await http.post(urls, body: {
            'id':jobId
              ,
            'jobdescription': jobdescription,
            'jobtimefrom': jobtimefrom,
            'jobtimeto': jobtimeto,


            'salary': salary,
            'noof_vaccancy': lattitude,
            'jobnumber': longitude,
            'datefrom': datefrom,
            'dateto': dateto,

            });

            if (response.statusCode == 200) {
            String status = jsonDecode(response.body)['status'];
            if (status == 'ok') {
            Fluttertoast.showToast(msg: 'Success');
            Navigator.push(context, MaterialPageRoute(builder: (context) => const viewsts(title: "title")));

            } else {
            Fluttertoast.showToast(msg: 'Not Added');
            }
            } else {
            Fluttertoast.showToast(msg: 'Failed');
            }
            } catch (e) {
            Fluttertoast.showToast(msg: e.toString());
            }

            },
              child: const Text('Save Changes'),
            ),
          ],
        ),
      ),
    );
  }

  // Helper function to build text fields
  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
