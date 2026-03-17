// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:parttime/viewmyjobs.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
// class Editlongjobpost extends StatefulWidget {
//   // Constructor to receive job details from the previous page
//   final String jobId;
//   final String jobDescription;
//   final String fromDate;
//   final String toDate;
//   final String status;
//   final String salary;
//   final String latitude;
//   final String longitude;
//   final String timeFrom;
//   final String timeTo;
//   final String experience;
//   final String qualification;
//
//
//   const Editlongjobpost({
//     Key? key,
//     required this.jobId,
//     required this.jobDescription,
//     required this.fromDate,
//     required this.toDate,
//     required this.status,
//     required this.salary,
//     required this.latitude,
//     required this.longitude,
//     required this.timeFrom,
//     required this.timeTo,
//     required this.experience,
//     required this.qualification,
//
//   }) : super(key: key);
//
//   @override
//   _EditlongjobpostState createState() => _EditlongjobpostState();
// }
//
// class _EditlongjobpostState extends State<Editlongjobpost> {
//   // Controllers to handle the TextField inputs
//   late TextEditingController _jobDescriptionController;
//   late TextEditingController _fromDateController;
//   late TextEditingController _toDateController;
//   late TextEditingController _statusController;
//   late TextEditingController _salaryController;
//   late TextEditingController _latitudeController;
//   late TextEditingController _longitudeController;
//   late TextEditingController _timeFromController;
//   late TextEditingController _timeToController;
//   late TextEditingController _experienceController;
//   late TextEditingController _qualificationController;
//   late String jobId;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Initialize the controllers with the current job details
//     _jobDescriptionController = TextEditingController(text: widget.jobDescription);
//     _fromDateController = TextEditingController(text: widget.fromDate);
//     _toDateController = TextEditingController(text: widget.toDate);
//     _statusController = TextEditingController(text: widget.status);
//     _salaryController = TextEditingController(text: widget.salary);
//     _latitudeController = TextEditingController(text: widget.latitude);
//     _longitudeController = TextEditingController(text: widget.longitude);
//     _timeFromController = TextEditingController(text: widget.timeFrom);
//     _timeToController = TextEditingController(text: widget.timeTo);
//     _experienceController =TextEditingController(text: widget.experience);
//     _qualificationController =TextEditingController(text: widget.qualification);
//     jobId = widget.jobId;
//
//   }
//
//   @override
//   void dispose() {
//     // Dispose the controllers when not needed
//     _jobDescriptionController.dispose();
//     _fromDateController.dispose();
//     _toDateController.dispose();
//     _statusController.dispose();
//     _salaryController.dispose();
//     _latitudeController.dispose();
//     _longitudeController.dispose();
//     _timeFromController.dispose();
//     _timeToController.dispose();
//     _qualificationController.dispose();
//     _experienceController.dispose();
//     super.dispose();
//   }
//
//   // Function to save the edited job details (this could involve a backend call)
//   void saveJobDetails() {
//     // // Here you can handle the API call to save the edited job details
//     // print('Saving job details:');
//     // print('Job ID: ${widget.jobId}');
//     // print('Job Description: ${_jobDescriptionController.text}');
//     // print('From Date: ${_fromDateController.text}');
//     // print('To Date: ${_toDateController.text}');
//     // print('Status: ${_statusController.text}');
//     // print('Salary: ${_salaryController.text}');
//     // print('Latitude: ${_latitudeController.text}');
//     // print('Longitude: ${_longitudeController.text}');
//     // print('Time From: ${_timeFromController.text}');
//     // print('Time To: ${_timeToController.text}');
//     //
//     // // Navigate back after saving
//     // Navigator.pop(context);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Edit Job'),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.save),
//             onPressed: saveJobDetails,
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: [
//             _buildTextField('Job Description', _jobDescriptionController),
//             _buildTextField('From Date', _fromDateController),
//             _buildTextField('To Date', _toDateController),
//             _buildTextField('Status', _statusController),
//             _buildTextField('Salary', _salaryController),
//             _buildTextField('Latitude', _latitudeController),
//             _buildTextField('Longitude', _longitudeController),
//             _buildTextField('Time From', _timeFromController),
//             _buildTextField('Time To', _timeToController),
//             _buildTextField('Qualification', _qualificationController),
//             _buildTextField('Experience', _experienceController),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed:()  async {
//                 // if (_formKey.currentState?.validate() ?? false) {
//                 String jobdescription = _jobDescriptionController.text;
//                 String jobtimefrom = _timeFromController.text;
//                 String jobtimeto = _timeToController.text;
//                 String experience = _experienceController.text;
//                 String qualification = _qualificationController.text;
//                 String salary = _salaryController.text;
//                 String lattitude = _latitudeController.text;
//                 String longitude = _longitudeController.text;
//                 String datefrom = _fromDateController.text;
//                 String dateto = _toDateController.text;
//
//
//                 SharedPreferences sh = await SharedPreferences.getInstance();
//                 String url = sh.getString('url') ?? '';
//                 String lid = sh.getString('lid') ?? '';
//                 final urls = Uri.parse(url + "/edit_longterm_jobpost");
//
//                 try {
//                   final response = await http.post(urls, body: {
//                     'id':jobId
//                     ,
//                     'jobdescription': jobdescription,
//                     'jobtimefrom': jobtimefrom,
//                     'jobtimeto': jobtimeto,
//                     'experience':experience,
//                     'qualification':qualification,
//                     'salary': salary,
//                     'lattitude': lattitude,
//                     'longitude': longitude,
//                     'datefrom': datefrom,
//                     'dateto': dateto,
//
//                   });
//
//                   if (response.statusCode == 200) {
//                     String status = jsonDecode(response.body)['status'];
//                     if (status == 'ok') {
//                       Fluttertoast.showToast(msg: 'Success');
//                       Navigator.push(context, MaterialPageRoute(builder: (context) => viewsts(title: "title")));
//
//                     } else {
//                       Fluttertoast.showToast(msg: 'Not Added');
//                     }
//                   } else {
//                     Fluttertoast.showToast(msg: 'Failed');
//                   }
//                 } catch (e) {
//                   Fluttertoast.showToast(msg: e.toString());
//                 }
//
//               },
//               child: Text('Save Changes'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Helper function to build text fields
//   Widget _buildTextField(String label, TextEditingController controller) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(),
//         ),
//       ),
//     );
//   }
// }
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:parttime/viewmyjobs.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
// class Editlongjobpost extends StatefulWidget {
//   final String jobId;
//   final String jobDescription;
//   final String fromDate;
//   final String toDate;
//   final String status;
//   final String salary;
//   final String latitude;
//   final String longitude;
//   final String timeFrom;
//   final String timeTo;
//   final String experience;
//   final String qualification;
//
//   const Editlongjobpost({
//     Key? key,
//     required this.jobId,
//     required this.jobDescription,
//     required this.fromDate,
//     required this.toDate,
//     required this.status,
//     required this.salary,
//     required this.latitude,
//     required this.longitude,
//     required this.timeFrom,
//     required this.timeTo,
//     required this.experience,
//     required this.qualification,
//   }) : super(key: key);
//
//   @override
//   _EditlongjobpostState createState() => _EditlongjobpostState();
// }
//
// class _EditlongjobpostState extends State<Editlongjobpost> {
//   // Controllers for TextFields
//   late TextEditingController _jobDescriptionController;
//   late TextEditingController _fromDateController;
//   late TextEditingController _toDateController;
//   late TextEditingController _statusController;
//   late TextEditingController _salaryController;
//   late TextEditingController _latitudeController;
//   late TextEditingController _longitudeController;
//   late TextEditingController _timeFromController;
//   late TextEditingController _timeToController;
//   late TextEditingController _experienceController;
//   late TextEditingController _qualificationController;
//
//   // Dropdown values
//   List<String> _experienceOptions = [
//     'Fresher (No prior experience)',
//     '3 months',
//     '6 months',
//     '1 year',
//     '2 to 5 years',
//     '5 years or more',
//   ];
//
//   List<String> _qualificationOptions = ['10', '+2', 'Degree', 'Master Degree'];
//
//   String? _selectedExperience;
//   String? _selectedQualification;
//
//   late String jobId;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Initialize the controllers with the current job details
//     _jobDescriptionController = TextEditingController(text: widget.jobDescription);
//     _fromDateController = TextEditingController(text: widget.fromDate);
//     _toDateController = TextEditingController(text: widget.toDate);
//     _statusController = TextEditingController(text: widget.status);
//     _salaryController = TextEditingController(text: widget.salary);
//     _latitudeController = TextEditingController(text: widget.latitude);
//     _longitudeController = TextEditingController(text: widget.longitude);
//     _timeFromController = TextEditingController(text: widget.timeFrom);
//     _timeToController = TextEditingController(text: widget.timeTo);
//     _experienceController = TextEditingController(text: widget.experience);
//     _qualificationController = TextEditingController(text: widget.qualification);
//
//     // Set the initial selected values for experience and qualification
//     _selectedExperience = widget.experience;
//     _selectedQualification = widget.qualification;
//
//     jobId = widget.jobId;
//   }
//
//   @override
//   void dispose() {
//     // Dispose controllers when not needed
//     _jobDescriptionController.dispose();
//     _fromDateController.dispose();
//     _toDateController.dispose();
//     _statusController.dispose();
//     _salaryController.dispose();
//     _latitudeController.dispose();
//     _longitudeController.dispose();
//     _timeFromController.dispose();
//     _timeToController.dispose();
//     _experienceController.dispose();
//     _qualificationController.dispose();
//     super.dispose();
//   }
//
//   // Function to save the edited job details (this could involve a backend call)
//   void saveJobDetails() {
//     // Here you can handle the API call to save the edited job details
//     print('Saving job details:');
//     print('Job ID: ${widget.jobId}');
//     print('Job Description: ${_jobDescriptionController.text}');
//     print('From Date: ${_fromDateController.text}');
//     print('To Date: ${_toDateController.text}');
//     print('Status: ${_statusController.text}');
//     print('Salary: ${_salaryController.text}');
//     print('Latitude: ${_latitudeController.text}');
//     print('Longitude: ${_longitudeController.text}');
//     print('Time From: ${_timeFromController.text}');
//     print('Time To: ${_timeToController.text}');
//     print('Job Description: ${_jobDescriptionController.text}');
//     // Navigate back after saving
//     Navigator.pop(context);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Edit Job'),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.save),
//             onPressed: saveJobDetails,
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: [
//             _buildTextField('Job Description', _jobDescriptionController),
//             _buildTextField('From Date', _fromDateController),
//             _buildTextField('To Date', _toDateController),
//             _buildTextField('Status', _statusController),
//             _buildTextField('Salary', _salaryController),
//             _buildTextField('Latitude', _latitudeController),
//             _buildTextField('Longitude', _longitudeController),
//             _buildTextField('Time From', _timeFromController),
//             _buildTextField('Time To', _timeToController),
//
//             // Experience Dropdown
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 8.0),
//               child: DropdownButtonFormField<String>(
//                 value: _selectedExperience,
//                 decoration: InputDecoration(
//                   labelText: 'Experience',
//                   border: OutlineInputBorder(),
//                 ),
//                 items: _experienceOptions.map((String value) {
//                   return DropdownMenuItem<String>(
//                     value: value,
//                     child: Text(value),
//                   );
//                 }).toList(),
//                 onChanged: (value) {
//                   setState(() {
//                     _selectedExperience = value;
//                     _experienceController.text = value!;
//                   });
//                 },
//               ),
//             ),
//
//             // Qualification Dropdown
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 8.0),
//               child: DropdownButtonFormField<String>(
//                 value: _selectedQualification,
//                 decoration: InputDecoration(
//                   labelText: 'Qualification',
//                   border: OutlineInputBorder(),
//                 ),
//                 items: _qualificationOptions.map((String value) {
//                   return DropdownMenuItem<String>(
//                     value: value,
//                     child: Text(value),
//                   );
//                 }).toList(),
//                 onChanged: (value) {
//                   setState(() {
//                     _selectedQualification = value;
//                     _qualificationController.text = value!;
//                   });
//                 },
//               ),
//             ),
//
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () async {
//                 String jobdescription = _jobDescriptionController.text;
//                 String jobtimefrom = _timeFromController.text;
//                 String jobtimeto = _timeToController.text;
//                 String experience = _experienceController.text;
//                 String qualification = _qualificationController.text;
//                 String salary = _salaryController.text;
//                 String lattitude = _latitudeController.text;
//                 String longitude = _longitudeController.text;
//                 String datefrom = _fromDateController.text;
//                 String dateto = _toDateController.text;
//
//                 SharedPreferences sh = await SharedPreferences.getInstance();
//                 String url = sh.getString('url') ?? '';
//                 String lid = sh.getString('lid') ?? '';
//                 final urls = Uri.parse(url + "/edit_longterm_jobpost");
//
//                 try {
//                   final response = await http.post(urls, body: {
//                     'id': jobId,
//                     'jobdescription': jobdescription,
//                     'jobtimefrom': jobtimefrom,
//                     'jobtimeto': jobtimeto,
//                     'experience': experience,
//                     'qualification': qualification,
//                     'salary': salary,
//                     'lattitude': lattitude,
//                     'longitude': longitude,
//                     'datefrom': datefrom,
//                     'dateto': dateto,
//                   });
//
//                   if (response.statusCode == 200) {
//                     String status = jsonDecode(response.body)['status'];
//                     if (status == 'ok') {
//                       Fluttertoast.showToast(msg: 'Success');
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => viewsts(title: "title")),
//                       );
//                     } else {
//                       Fluttertoast.showToast(msg: 'Not Added');
//                     }
//                   } else {
//                     Fluttertoast.showToast(msg: 'Failed');
//                   }
//                 } catch (e) {
//                   Fluttertoast.showToast(msg: e.toString());
//                 }
//               },
//               child: Text('Save Changes'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Helper function to build text fields
//   Widget _buildTextField(String label, TextEditingController controller) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(),
//         ),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:parttime/viewmyjobs.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Editlongjobpost extends StatefulWidget {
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
  final String experience;
  final String qualification;

  const Editlongjobpost({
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
    required this.experience,
    required this.qualification,
  }) : super(key: key);

  @override
  _EditlongjobpostState createState() => _EditlongjobpostState();
}

class _EditlongjobpostState extends State<Editlongjobpost> {
  // Controllers for TextFields
  late TextEditingController _jobDescriptionController;
  late TextEditingController _fromDateController;
  late TextEditingController _toDateController;
  late TextEditingController _statusController;
  late TextEditingController _salaryController;
  late TextEditingController _latitudeController;
  late TextEditingController _longitudeController;
  late TextEditingController _timeFromController;
  late TextEditingController _timeToController;
  late TextEditingController _experienceController;
  late TextEditingController _qualificationController;

  // Dropdown values
  final List<String> _experienceOptions = [
    'Fresher (No prior experience)',
    '3 months',
    '6 months',
    '1 year',
    '2 to 5 years',
    '5 years or more',
  ];

  final List<String> _qualificationOptions = ['10', '+2', 'Degree', 'Master Degree'];

  String? _selectedExperience;
  String? _selectedQualification;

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
    _experienceController = TextEditingController(text: widget.experience);
    _qualificationController = TextEditingController(text: widget.qualification);

    // Set the initial selected values for experience and qualification
    _selectedExperience = widget.experience;
    _selectedQualification = widget.qualification;

    jobId = widget.jobId;
  }

  @override
  void dispose() {
    // Dispose controllers when not needed
    _jobDescriptionController.dispose();
    _fromDateController.dispose();
    _toDateController.dispose();
    _statusController.dispose();
    _salaryController.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    _timeFromController.dispose();
    _timeToController.dispose();
    _experienceController.dispose();
    _qualificationController.dispose();
    super.dispose();
  }

  // Function to save the edited job details (this could involve a backend call)
  void saveJobDetails() async {
    String jobdescription = _jobDescriptionController.text;
    String jobtimefrom = _timeFromController.text;
    String jobtimeto = _timeToController.text;
    String experience = _experienceController.text;
    String qualification = _qualificationController.text;
    String salary = _salaryController.text;
    String lattitude = _latitudeController.text;
    String longitude = _longitudeController.text;
    String datefrom = _fromDateController.text;
    String dateto = _toDateController.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url') ?? '';
    String lid = sh.getString('lid') ?? '';
    final urls = Uri.parse("$url/edit_longterm_jobpost");

    try {
      final response = await http.post(urls, body: {
        'id': jobId,
        'jobdescription': jobdescription,
        'jobtimefrom': jobtimefrom,
        'jobtimeto': jobtimeto,
        'experience': experience,
        'qualification': qualification,
        'salary': salary,
        'noof_vaccancy': lattitude,
        'jobnumber': longitude,
        'datefrom': datefrom,
        'dateto': dateto,
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Job details updated successfully!');
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const viewsts(title: "Your Title")),
          );
        } else {
          Fluttertoast.showToast(msg: 'Failed to update job details');
        }
      } else {
        Fluttertoast.showToast(msg: 'Request failed with status: ${response.statusCode}');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Error: ${e.toString()}');
    }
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
            _buildTextField('No of Vaccancies', _latitudeController),
            _buildTextField('Jobnumber', _longitudeController),
            _buildTextField('Time From', _timeFromController),
            _buildTextField('Time To', _timeToController),

            // Experience Dropdown
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: DropdownButtonFormField<String>(
                initialValue: _selectedExperience,
                decoration: const InputDecoration(
                  labelText: 'Experience',
                  border: OutlineInputBorder(),
                ),
                items: _experienceOptions.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedExperience = value;
                    _experienceController.text = value!;
                  });
                },
              ),
            ),

            // Qualification Dropdown
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: DropdownButtonFormField<String>(
                initialValue: _selectedQualification,
                decoration: const InputDecoration(
                  labelText: 'Qualification',
                  border: OutlineInputBorder(),
                ),
                items: _qualificationOptions.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedQualification = value;
                    _qualificationController.text = value!;
                  });
                },
              ),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveJobDetails,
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
