// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:flutter/material.dart';
// import 'package:parttime/homedemo.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// void main() => runApp(Add_Vaccancy_Short());
//
// class Add_Vaccancy_Short extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Job Vacancy Form',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         visualDensity: VisualDensity.adaptivePlatformDensity,
//       ),
//       home: JobVacancyForm(),
//     );
//   }
// }
//
// class JobVacancyForm extends StatefulWidget {
//   @override
//   _JobVacancyFormState createState() => _JobVacancyFormState();
// }
//
// class _JobVacancyFormState extends State<JobVacancyForm> {
//   final _formKey = GlobalKey<FormState>();
//   TextEditingController _descriptionController = TextEditingController();
//   TextEditingController _salaryController = TextEditingController();
//   TextEditingController _experienceController = TextEditingController();
//   TextEditingController _nofovaccancyController = TextEditingController();
//   TextEditingController _jobnumberController = TextEditingController();
//   TextEditingController _jobtimefromController = TextEditingController();
//   TextEditingController _jobtimetoController = TextEditingController();
//   TextEditingController _statusController = TextEditingController();
//   TextEditingController _datefromController = TextEditingController();
//   TextEditingController _datetoController = TextEditingController();
//   TextEditingController _qualificationController = TextEditingController();
//   DateTime? _selectedStartDate;
//   DateTime? _selectedEndDate;
//   TimeOfDay? _selectedFromTime;
//   TimeOfDay? _selectedToTime;
//
//   // Date Picker for Start Date and End Date
//   Future<void> _selectDate(BuildContext context, bool isStartDate) async {
//     final DateTime pickedDate = (await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//     ))!;
//     if (pickedDate != null) {
//       setState(() {
//         if (isStartDate) {
//           _selectedStartDate = pickedDate;
//         } else {
//           _selectedEndDate = pickedDate;
//         }
//       });
//     }
//   }
//
//   // Time Picker for From Time and To Time
//   Future<void> _selectTime(BuildContext context, bool isFromTime) async {
//     final TimeOfDay? pickedTime = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//     );
//     if (pickedTime != null) {
//       setState(() {
//         if (isFromTime) {
//           _selectedFromTime = pickedTime;
//         } else {
//           _selectedToTime = pickedTime;
//         }
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Add Job Vacancy (Shorterm)'),
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.orange, Colors.white],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Job Description
//                 TextFormField(
//                   controller: _descriptionController,
//                   decoration: InputDecoration(
//                     labelText: 'Job Description',
//                     labelStyle: TextStyle(color: Colors.orange),
//                     prefixIcon: Icon(Icons.description, color: Colors.orange),
//                     border: OutlineInputBorder(),
//                     filled: true,
//                     fillColor: Colors.grey[100],
//                   ),
//                   maxLines: 4,
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter a job description';
//                     }
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 20),
//
//                 // Salary
//                 TextFormField(
//                   controller: _salaryController,
//                   decoration: InputDecoration(
//                     labelText: 'Salary',
//                     labelStyle: TextStyle(color: Colors.orange),
//                     prefixIcon: Icon(Icons.money, color: Colors.orange),
//                     border: OutlineInputBorder(),
//                     filled: true,
//                     fillColor: Colors.grey[100],
//                   ),
//                   keyboardType: TextInputType.number,
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter a salary';
//                     }
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 20),
//
//                 // Location
//                 TextFormField(
//                   controller: _nofovaccancyController,
//                   decoration: InputDecoration(
//                     labelText: 'Latitude',
//                     labelStyle: TextStyle(color: Colors.orange),
//                     prefixIcon: Icon(Icons.location_on, color: Colors.orange),
//                     border: OutlineInputBorder(),
//                     filled: true,
//                     fillColor: Colors.grey[100],
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter a latitude';
//                     }
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 20),
//
//                 TextFormField(
//                   controller: _jobnumberController,
//                   decoration: InputDecoration(
//                     labelText: 'Longitude',
//                     labelStyle: TextStyle(color: Colors.orange),
//                     prefixIcon: Icon(Icons.location_on, color: Colors.orange),
//                     border: OutlineInputBorder(),
//                     filled: true,
//                     fillColor: Colors.grey[100],
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter a longitude';
//                     }
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 20),
//
//                 // From Date
//                 InkWell(
//                   onTap: () => _selectDate(context, true),
//                   child: AbsorbPointer(
//                     child: TextFormField(
//                       controller: _datefromController,
//                       decoration: InputDecoration(
//                         labelText: _selectedStartDate == null
//                             ? 'From Date'
//                             : 'From Date: ${_selectedStartDate!.toLocal()}'.split(' ')[0],
//                         labelStyle: TextStyle(color: Colors.orange),
//                         prefixIcon: Icon(Icons.date_range, color: Colors.orange),
//                         border: OutlineInputBorder(),
//                         filled: true,
//                         fillColor: Colors.grey[100],
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 20),
//
//                 // To Date
//                 InkWell(
//                   onTap: () => _selectDate(context, false),
//                   child: AbsorbPointer(
//                     child: TextFormField(
//                       controller: _datetoController,
//                       decoration: InputDecoration(
//                         labelText: _selectedEndDate == null
//                             ? 'To Date'
//                             : 'To Date: ${_selectedEndDate!.toLocal()}'.split(' ')[0],
//                         labelStyle: TextStyle(color: Colors.orange),
//                         prefixIcon: Icon(Icons.date_range, color: Colors.orange),
//                         border: OutlineInputBorder(),
//                         filled: true,
//                         fillColor: Colors.grey[100],
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 20),
//
//                 // From Time
//                 InkWell(
//                   onTap: () => _selectTime(context, true),
//                   child: AbsorbPointer(
//                     child: TextFormField(
//                       controller: _jobtimefromController,
//                       decoration: InputDecoration(
//                         labelText: _selectedFromTime == null
//                             ? 'From Time'
//                             : 'From Time: ${_selectedFromTime!.format(context)}',
//                         labelStyle: TextStyle(color: Colors.orange),
//                         prefixIcon: Icon(Icons.access_time, color: Colors.orange),
//                         border: OutlineInputBorder(),
//                         filled: true,
//                         fillColor: Colors.grey[100],
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 20),
//
//                 // To Time
//                 InkWell(
//                   onTap: () => _selectTime(context, false),
//                   child: AbsorbPointer(
//                     child: TextFormField(
//                       controller: _jobtimetoController,
//                       decoration: InputDecoration(
//                         labelText: _selectedToTime == null
//                             ? 'To Time'
//                             : 'To Time: ${_selectedToTime!.format(context)}',
//                         labelStyle: TextStyle(color: Colors.orange),
//                         prefixIcon: Icon(Icons.access_time, color: Colors.orange),
//                         border: OutlineInputBorder(),
//                         filled: true,
//                         fillColor: Colors.grey[100],
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 30),
//
//                 // Submit Button
//                 Center(
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       primary: Colors.orange, // Button color
//                       onPrimary: Colors.white, // Text color
//                       padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(30),
//                       ),
//                     ),
//                     onPressed: () async {
//                       if (_formKey.currentState?.validate() ?? false) {
//                         // Form is valid, proceed with submission
//                         // ScaffoldMessenger.of(context).showSnackBar(
//                         //   SnackBar(content: Text('Job Vacancy Added')),
//                         // );
//
//                         String jobdescription = _descriptionController.text;
//                         String jobtimefrom = _jobtimefromController.text;
//                         String jobtimeto = _jobtimetoController.text;
//                         String status = _statusController.text;
//                         String salary = _salaryController.text;
//                         String latitude = _nofovaccancyController.text;
//                         String longitude = _jobnumberController.text;
//                         String datefrom = _datefromController.text;
//                         String dateto = _datetoController.text;
//                         String experience = _experienceController.text;
//                         String qualification = _qualificationController.text;
//
//
//                         SharedPreferences sh = await SharedPreferences.getInstance();
//                         String url = sh.getString('url').toString();
//                         String lid=sh.getString('lid').toString();
//                         final urls = Uri.parse(url + "/Jobprovider_addvaccancy");
//
//                         try {
//                           final response = await http.post(urls, body: {
//                             'jpid':lid,
//                             'jobdescription':jobdescription,
//                             'jobtimefrom':jobtimefrom,
//                             'jobtimeto':jobtimeto,
//                             'status':status,
//                             'salary':salary,
//                             'latitude':latitude,
//                             'longitude':longitude,
//                             'datefrom':datefrom,
//                             'dateto':dateto,
//                             'experience':experience,
//                             'qualification':qualification,
//
//
//                           });
//
//                           if (response.statusCode == 200) {
//                             String status = jsonDecode(response.body)['status'];
//                             if (status == 'ok') {
//                               Fluttertoast.showToast(msg: 'Success');
//                               String type = jsonDecode(response.body)['type'];
//                               String lid = jsonDecode(response.body)['lid'].toString();
//                               sh.setString("lid", lid);
//
// // Navigate based on user type
//                               if (type == 'user') {
//                                 Navigator.push(
//                                     context, MaterialPageRoute(builder: (context) => HomePage(),));
// // Navigate to user home page if the user type is 'user'
//                               } else if (type == 'jobprovider') {
// // Navigate to user home page if the user type is 'user'
//                                 Navigator.push(
//                                     context, MaterialPageRoute(builder: (context) => HomePage(),));
//                               }
//                             } else {
//                               Fluttertoast.showToast(msg: 'Invalid username or password');
//                             }
//                           } else {
//                             Fluttertoast.showToast(msg: 'Network Error');
//                           }
//                         } catch (e) {
//                           Fluttertoast.showToast(msg: e.toString());
//                         } finally {
//                           setState(() {});
//                         }
//
//
//
//
//
//                       }
//                     },
//                     child: Text('Add Post', style: TextStyle(fontSize: 16)),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
// void senddata() async {
//  }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:parttime/homedemo.dart';

void main() => runApp(const Add_Vaccancy_Short());

class Add_Vaccancy_Short extends StatelessWidget {
  const Add_Vaccancy_Short({super.key});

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
  final TextEditingController _experienceController = TextEditingController();
  final TextEditingController _nofovaccancyController = TextEditingController();
  final TextEditingController _jobnumberController = TextEditingController();
  final TextEditingController _jobtimefromController = TextEditingController();
  final TextEditingController _jobtimetoController = TextEditingController();
  final TextEditingController _statusController = TextEditingController();
  final TextEditingController _datefromController = TextEditingController();
  final TextEditingController _datetoController = TextEditingController();
  final TextEditingController _qualificationController = TextEditingController();
  DateTime? _selectedStartDate;
  DateTime? _selectedEndDate;
  TimeOfDay? _selectedFromTime;
  TimeOfDay? _selectedToTime;

  // Date Picker for Start Date and End Date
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
          _datefromController.text = _selectedStartDate!.toLocal().toString().split(' ')[0]; // Format date as YYYY-MM-DD
        } else {
          _selectedEndDate = pickedDate;
          _datetoController.text = _selectedEndDate!.toLocal().toString().split(' ')[0]; // Format date as YYYY-MM-DD
        }
      });
    }
  }

  // Time Picker for From Time and To Time
  Future<void> _selectTime(BuildContext context, bool isFromTime) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {
      setState(() {
        if (isFromTime) {
          _selectedFromTime = pickedTime;
          _jobtimefromController.text = _selectedFromTime!.format(context); // Format time as HH:mm AM/PM
        } else {
          _selectedToTime = pickedTime;
          _jobtimetoController.text = _selectedToTime!.format(context); // Format time as HH:mm AM/PM
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Job Vacancy (Shorterm)'),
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
                  decoration: InputDecoration(
                    labelText: 'Job Description',
                    labelStyle: const TextStyle(color: Colors.orange),
                    prefixIcon: const Icon(Icons.description, color: Colors.orange),
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                  maxLines: 4,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a job description';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Salary
                TextFormField(
                  controller: _salaryController,
                  decoration: InputDecoration(
                    labelText: 'Salary',
                    labelStyle: const TextStyle(color: Colors.orange),
                    prefixIcon: const Icon(Icons.money, color: Colors.orange),
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.grey[100],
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
                  decoration: InputDecoration(
                    labelText: 'No of Vacancies',
                    labelStyle: const TextStyle(color: Colors.orange),
                    prefixIcon: const Icon(Icons.confirmation_num, color: Colors.orange),
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.grey[100],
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
                  decoration: InputDecoration(
                    labelText: 'Your Job Number',
                    labelStyle: const TextStyle(color: Colors.orange),
                    prefixIcon: const Icon(Icons.format_list_numbered_outlined, color: Colors.orange),
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a job number to identify your jobs';
                    }
                    if (!RegExp(r'^\d+$').hasMatch(value)) {
                      return 'Only numbers allowed';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // From Date
                TextFormField(
                  controller: _datefromController,
                  decoration: InputDecoration(
                    labelText: _selectedStartDate == null
                        ? 'From Date'
                        : 'From Date: ${_selectedStartDate!.toLocal()}'.split(' ')[0],
                    labelStyle: const TextStyle(color: Colors.orange),
                    prefixIcon: const Icon(Icons.date_range, color: Colors.orange),
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                  readOnly: true, // Make the field readonly
                  onTap: () => _selectDate(context, true), // Trigger the date picker
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter from date';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // To Date
                TextFormField(
                  controller: _datetoController,
                  decoration: InputDecoration(
                    labelText: _selectedEndDate == null
                        ? 'To Date'
                        : 'To Date: ${_selectedEndDate!.toLocal()}'.split(' ')[0],
                    labelStyle: const TextStyle(color: Colors.orange),
                    prefixIcon: const Icon(Icons.date_range, color: Colors.orange),
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                  readOnly: true, // Make the field readonly
                  onTap: () => _selectDate(context, false), // Trigger the date picker
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter to date';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // From Time
                TextFormField(
                  controller: _jobtimefromController,
                  decoration: InputDecoration(
                    labelText: _selectedFromTime == null
                        ? 'From Time'
                        : 'From Time: ${_selectedFromTime!.format(context)}',
                    labelStyle: const TextStyle(color: Colors.orange),
                    prefixIcon: const Icon(Icons.access_time, color: Colors.orange),
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                  readOnly: true, // Make the field readonly
                  onTap: () => _selectTime(context, true), // Trigger the time picker
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter from time';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // To Time
                TextFormField(
                  controller: _jobtimetoController,
                  decoration: InputDecoration(
                    labelText: _selectedToTime == null
                        ? 'To Time'
                        : 'To Time: ${_selectedToTime!.format(context)}',
                    labelStyle: const TextStyle(color: Colors.orange),
                    prefixIcon: const Icon(Icons.access_time, color: Colors.orange),
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                  readOnly: true, // Make the field readonly
                  onTap: () => _selectTime(context, false), // Trigger the time picker
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter to date';
                    }
                    return null;
                  },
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
                    onPressed: () async {
                      if (_formKey.currentState?.validate() ?? false) {
                        String jobdescription = _descriptionController.text;
                        String jobtimefrom = _jobtimefromController.text;
                        String jobtimeto = _jobtimetoController.text;


                        String salary = _salaryController.text;
                        String nofovaccancy = _nofovaccancyController.text;
                        String jobnumber = _jobnumberController.text;
                        String datefrom = _datefromController.text;
                        String dateto = _datetoController.text;


                        SharedPreferences sh = await SharedPreferences.getInstance();
                        String url = sh.getString('url') ?? '';
                        // String lid = sh.getString('jpid') ?? '';
                        String lid = sh.getString('lid') ?? '';
                        if (lid.isEmpty) {
                          Fluttertoast.showToast(msg: 'Job Provider ID not found');
                          return;
                        }

                        final urls = Uri.parse("$url/Jobprovider_addvaccancy");

                        try {
                          final response = await http.post(urls, body: {
                            'jpid': lid,
                            'jobdescription': jobdescription,
                            'jobtimefrom': jobtimefrom,
                            'jobtimeto': jobtimeto,


                            'salary': salary,
                            'noof_vaccancy': nofovaccancy,
                            'jobnumber': jobnumber,
                            'datefrom': datefrom,
                            'dateto': dateto,

                          });

                          if (response.statusCode == 200) {
                            String status = jsonDecode(response.body)['task'];
                            if (status == 'ok') {
                              Fluttertoast.showToast(msg: 'Success');
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));

                            } else {
                              Fluttertoast.showToast(msg: 'Not Added');
                            }
                          } else {
                            Fluttertoast.showToast(msg: 'Failed');
                          }
                        } catch (e) {
                          Fluttertoast.showToast(msg: e.toString());
                        }
                      }
                    },
                    child: const Text('Add Post', style: TextStyle(fontSize: 16)),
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
