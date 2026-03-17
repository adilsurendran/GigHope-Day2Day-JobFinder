


import 'package:flutter/material.dart';
import 'package:parttime/viewLongtermjob.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() => runApp(const Add_Vaccancy_Long());

class Add_Vaccancy_Long extends StatelessWidget {
  const Add_Vaccancy_Long({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Job Vacancy Form',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const JobVacancyForm(),
    );
  }
}

class JobVacancyForm extends StatefulWidget {
  const JobVacancyForm({super.key});

  @override
  _JobVacancyFormState createState() => _JobVacancyFormState();
}

class _JobVacancyFormState extends State<JobVacancyForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _salaryController = TextEditingController();
  final TextEditingController _nofovaccancyController = TextEditingController();
  final TextEditingController _jobnumberController = TextEditingController();
  final TextEditingController _datefromController = TextEditingController();
  final TextEditingController _datetoController = TextEditingController();
  final TextEditingController _jobtimefromController = TextEditingController();
  final TextEditingController _jobtimetoController = TextEditingController();
  final TextEditingController _experienceController = TextEditingController();
  final TextEditingController _qualificationController = TextEditingController();

  // Experience and Qualification
  final List<String> _experienceOptions = [
    'Fresher (No prior experience)',
    '3 months',
    '6 months',
    '1 year',
    '2 to 5 years',
    '5 years or more'
  ];
  String? _selectedExperience;

  final List<String> _qualificationOptions = ['10', '+2', 'Degree', 'Master Degree'];
  String? _selectedQualification;

  // Date and Time selections
  DateTime? _selectedStartDate;
  DateTime? _selectedEndDate;
  TimeOfDay? _selectedFromTime;
  TimeOfDay? _selectedToTime;

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (pickedDate != null) {
      setState(() {
        if (isStartDate) {
          _selectedStartDate = pickedDate;
          _datefromController.text = _selectedStartDate!.toLocal().toString().split(' ')[0];
        } else {
          _selectedEndDate = pickedDate;
          _datetoController.text = _selectedEndDate!.toLocal().toString().split(' ')[0];
        }
      });
    }
  }

  Future<void> _selectTime(BuildContext context, bool isFromTime) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {
      setState(() {
        if (isFromTime) {
          _selectedFromTime = pickedTime;
          _jobtimefromController.text = _selectedFromTime!.format(context);
        } else {
          _selectedToTime = pickedTime;
          _jobtimetoController.text = _selectedToTime!.format(context);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Job Vacancy (Longterm)'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange, Colors.white],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Job Description
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Job Description',
                    prefixIcon: Icon(Icons.description, color: Colors.orange),
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 4,
                  validator: (value) => value!.isEmpty ? 'Enter a job description' : null,
                ),
                const SizedBox(height: 20),

                // Salary
                TextFormField(
                  controller: _salaryController,
                  decoration: const InputDecoration(
                    labelText: 'Salary',
                    prefixIcon: Icon(Icons.money, color: Colors.orange),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a salary';
                    }
                    if (!RegExp(r'^\d+$').hasMatch(value)) {
                      return 'Only numbers allowed';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

// No of Vacancies
                TextFormField(
                  controller: _nofovaccancyController,
                  decoration: const InputDecoration(
                    labelText: 'No of Vacancies',
                    prefixIcon: Icon(Icons.confirmation_num, color: Colors.orange),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter the number of vacancies';
                    }
                    if (!RegExp(r'^\d+$').hasMatch(value)) {
                      return 'Only numbers allowed';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

// Job Number
                TextFormField(
                  controller: _jobnumberController,
                  decoration: const InputDecoration(
                    labelText: 'Job Number',
                    prefixIcon: Icon(Icons.format_list_numbered_outlined, color: Colors.orange),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a job number';
                    }
                    if (!RegExp(r'^\d+$').hasMatch(value)) {
                      return 'Only numbers allowed';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Experience Dropdown
                DropdownButtonFormField<String>(
                  initialValue: _selectedExperience,
                  decoration: const InputDecoration(
                    labelText: 'Experience',
                    prefixIcon: Icon(Icons.access_time, color: Colors.orange),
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
                const SizedBox(height: 20),

                // Qualification Dropdown
                DropdownButtonFormField<String>(
                  initialValue: _selectedQualification,
                  decoration: const InputDecoration(
                    labelText: 'Qualification',
                    prefixIcon: Icon(Icons.school, color: Colors.orange),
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
                const SizedBox(height: 20),

                // Date and Time Inputs
                TextFormField(
                  controller: _datefromController,
                  decoration: const InputDecoration(
                    labelText: 'From Date',
                    prefixIcon: Icon(Icons.date_range, color: Colors.orange),
                    border: OutlineInputBorder(),
                  ),
                  readOnly: true,
                  onTap: () => _selectDate(context, true),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _datetoController,
                  decoration: const InputDecoration(
                    labelText: 'To Date',
                    prefixIcon: Icon(Icons.date_range, color: Colors.orange),
                    border: OutlineInputBorder(),
                  ),
                  readOnly: true,
                  onTap: () => _selectDate(context, false),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _jobtimefromController,
                  decoration: const InputDecoration(
                    labelText: 'From Time',
                    prefixIcon: Icon(Icons.access_time, color: Colors.orange),
                    border: OutlineInputBorder(),
                  ),
                  readOnly: true,
                  onTap: () => _selectTime(context, true),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _jobtimetoController,
                  decoration: const InputDecoration(
                    labelText: 'To Time',
                    prefixIcon: Icon(Icons.access_time, color: Colors.orange),
                    border: OutlineInputBorder(),
                  ),
                  readOnly: true,
                  onTap: () => _selectTime(context, false),
                ),
                const SizedBox(height: 30),

                // Submit Button
                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange, // Button color
                      foregroundColor: Colors.white, // Text color
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    // onPressed: () async {
                    //   if (_formKey.currentState?.validate() ?? false) {
                    //     SharedPreferences sh = await SharedPreferences.getInstance();
                    //     String url = sh.getString('url') ?? '';
                    //     String lid = sh.getString('lid') ?? '';
                    //     final urls = Uri.parse(url + "/Jobprovider_addvaccancy");
                    //
                    //     await http.post(urls, body: {
                    //       'jpid': lid,
                    //       'jobdescription': _descriptionController.text,
                    //       'jobtimefrom': _jobtimefromController.text,
                    //       'jobtimeto': _jobtimetoController.text,
                    //       'salary': _salaryController.text,
                    //       'lattitude': _latitudeController.text,
                    //       'longitude': _jobnumberController.text,
                    //       'datefrom': _datefromController.text,
                    //       'dateto': _datetoController.text,
                    //       'experience': _experienceController.text,
                    //       'qualification': _qualificationController.text,
                    //     });
                    //
                    //     Fluttertoast.showToast(msg: 'Job Added Successfully!');
                    //   }
                    // },
                    onPressed: () async {
                      if (_formKey.currentState?.validate() ?? false) {
                        try {
                          // Extract values from controllers into separate strings
                          String description = _descriptionController.text;
                          String salary = _salaryController.text;
                          String lattitude = _nofovaccancyController.text;
                          String longitude = _jobnumberController.text;
                          String dateFrom = _datefromController.text;
                          String dateTo = _datetoController.text;
                          String jobTimeFrom = _jobtimefromController.text;
                          String jobTimeTo = _jobtimetoController.text;
                          String experience = _experienceController.text;
                          String qualification = _qualificationController.text;

                          // Get the stored URL and lid from SharedPreferences
                          SharedPreferences sh = await SharedPreferences.getInstance();
                          String url = sh.getString('url') ?? '';
                          // String lid = sh.getString('lid') ?? '';
                          String lid = sh.getString('jid') ?? '';
                          if (lid.isEmpty) {
                            Fluttertoast.showToast(msg: 'Job Provider ID not found');
                            return;
                          }

                          // Prepare the URL and make the POST request
                          String requestUrl = Uri.parse("$url/Jobprovider_addvaccancy_long").toString();

                          final response = await http.post(Uri.parse(requestUrl), body: {
                            'jpid': lid,
                            'jobdescription': description,
                            'jobtimefrom': jobTimeFrom,
                            'jobtimeto': jobTimeTo,
                            'salary': salary,
                            'noof_vaccancy': lattitude,
                            'jobnumber': longitude,
                            'datefrom': dateFrom,
                            'dateto': dateTo,
                            'experience': experience,
                            'qualification': qualification,
                          });

                          // Check the response status and show a toast message
                          if (response.statusCode == 200) {
                            Fluttertoast.showToast(msg: 'Job Added Successfully!');
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const viewlongterm(title: '',)),
                            );
                          } else {
                            Fluttertoast.showToast(msg: 'Failed to add job. Please try again later.');
                          }
                        } catch (e) {
                          Fluttertoast.showToast(msg: 'An error occurred: $e');
                        }
                      }
                    },

                    child: const Text('Add Post'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
