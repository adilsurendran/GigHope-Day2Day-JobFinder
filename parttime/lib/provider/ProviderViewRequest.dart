
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:parttime/provider/ProviderViewRequest_Long.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';
// Ensure this import is correct for your HomePage
// Ensure this import is correct for your EditJobPage

class viewjobrequestfromuser extends StatefulWidget {
  const viewjobrequestfromuser({super.key, required this.title});

  final String title;

  @override
  State<viewjobrequestfromuser> createState() => _viewjobrequestfromuser();
}

Widget _buildInfoRow(IconData icon, String label, String value, {bool isStatus = false}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6.0),
    child: Row(
      children: [
        Icon(icon, size: 20, color: isStatus ? Colors.blue : Colors.grey[600]),
        const SizedBox(width: 8),
        Text(
          "$label: ",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 14,
              color: isStatus ? Colors.blue : Colors.black,
              fontWeight: isStatus ? FontWeight.bold : FontWeight.normal,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ),
  );
}

class _viewjobrequestfromuser extends State<viewjobrequestfromuser> {
  List<String> sid_ = <String>[];
  List<String> sname_ = <String>[];
  List<String> tname_ = <String>[];
  List<String> date_ = <String>[];
  List<String> time_ = <String>[];
  List<String> datefrom_ = <String>[];
  List<String> dateto_ = <String>[];
  List<String> status_ = <String>[];
  List<String> jobdescription_ = <String>[];
  List<String> plogo_ = <String>[];
  List<String> pname_ = <String>[];
  List<String> rating_ = <String>[];
  List<String> amount_ = <String>[];
  List<String> noof_vaccancy_ = <String>[];
  List<String> jobnumber_ = <String>[];


  String dropdownValue = "Short Term"; // Default dropdown value

  Future<void> view_college() async {
    List<String> sid = <String>[];
    List<String> sname = <String>[];
    List<String> tname = <String>[];
    List<String> date = <String>[];
    List<String> time = <String>[];
    List<String> datefrom = <String>[];
    List<String> dateto = <String>[];
    List<String> status = <String>[];
    List<String> jobdescription = <String>[];
    List<String> plogo = <String>[];
    List<String> pname = <String>[];
    List<String> rating = <String>[];
    List<String> amount = <String>[];
    List<String> noofVaccancy = <String>[];
    List<String> jobnumber = <String>[];


    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();

      String url = "$ip/viewjobrequestfromuser";
      var data = await http.post(Uri.parse(url), body: {'id': lid});
      var jsondata = json.decode(data.body);
      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        sid.add(arr[i]['id'].toString());
        jobdescription.add(arr[i]['jobdescription'].toString());
        sname.add(arr[i]['jobtimefrom'].toString());
        tname.add(arr[i]['jobtimeto'].toString());
        date.add(arr[i]['salary'].toString());
        time.add(arr[i]['lattitude'].toString());
        status.add(arr[i]['status'].toString());
        datefrom.add(arr[i]['datefrom'].toString());
        dateto.add(arr[i]['dateto'].toString());
        plogo.add(pref.getString("imgurl2").toString() + arr[i]['logo']!.toString());
        pname.add(arr[i]['cname']?.toString() ?? '');
        amount.add(arr[i]['amount']?.toString() ?? '');
        noofVaccancy.add(arr[i]['noof_vaccancy']?.toString() ?? '');
        jobnumber.add(arr[i]['jobnumber']?.toString() ?? '');

        rating.add(arr[i]['average_rating']?.toString() ?? '');
      }

      setState(() {
        sid_ = sid;
        sname_ = sname;
        tname_ = tname;
        status_ = status;
        date_ = date;
        time_ = time;
        datefrom_ = datefrom;
        dateto_ = dateto;
        jobdescription_ = jobdescription;
        plogo_ = plogo;
        pname_ = pname;
        rating_ = rating;
        amount_ = amount;
        jobnumber_= jobnumber;
        noof_vaccancy_ = noofVaccancy;

      });
    } catch (e) {
      print("Error ------------------- $e");
    }
  }


  // Function to handle the cancellation of the job request
  Future<void> cancelRequest(BuildContext context, String jobId, int index) async {
    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();

      String url = "$ip/cancel_request_short";
      var response = await http.post(
        Uri.parse(url),
        body: {'id': jobId}, // Pass the job ID to be canceled
      );

      var jsonResponse = json.decode(response.body);
      if (jsonResponse['status'] == 'ok') {
        // If successful, remove the canceled job from the list
        setState(() {
          sid_.removeAt(index);
          sname_.removeAt(index);
          tname_.removeAt(index);
          status_.removeAt(index);
          date_.removeAt(index);
          time_.removeAt(index);
          datefrom_.removeAt(index);
          dateto_.removeAt(index);
          jobdescription_.removeAt(index);
          plogo_.removeAt(index);
          pname_.removeAt(index);
          rating_.removeAt(index);
          amount_.removeAt(index);
          noof_vaccancy_.removeAt(index);
          jobnumber_.removeAt(index);
        });
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Request canceled successfully')));
      } else {
        // Handle error case
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to cancel request')));
      }
    } catch (e) {
      print("Error during cancellation: $e");
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Error occurred during cancellation')));
    }
  }



  @override
  void initState() {
    super.initState();
    view_college();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Request for Shorterm", style: TextStyle(color: Colors.white)),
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
      body: Column(
        children: [
          // Dropdown below the AppBar and above the ListView
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                DropdownButton<String>(
                  value: dropdownValue,
                  dropdownColor: Colors.white,
                  icon: const Icon(Icons.arrow_drop_down, color: Colors.black),
                  underline: Container(),
                  items: <String>['Short Term', 'Long Term']
                      .map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value, style: const TextStyle(color: Colors.black)),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      setState(() {
                        dropdownValue = newValue;
                      });

                      if (newValue == "Long Term") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const viewjobrequestfromuserlongtrem(title: '',), // Replace with the actual Long Term page
                          ),
                        );
                      }
                    }
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child:
            ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: sid_.length,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          // Profile Image & Seeker Name
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                backgroundImage: NetworkImage(plogo_[index]),
                                radius: 30,
                                onBackgroundImageError: (_, __) => const Icon(Icons.error, size: 30, color: Colors.red),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  pname_[index],
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),

                          const Divider(),

                          // Job Details
                          _buildInfoRow(Icons.work, "Job Number", jobnumber_[index]),
                          _buildInfoRow(Icons.people, "Vacancies", noof_vaccancy_[index]),
                          _buildInfoRow(Icons.star, "Rating", "${double.tryParse(rating_[index])?.toStringAsFixed(1) ?? 'N/A'}/5"),
                          _buildInfoRow(Icons.attach_money, "Amount", "\$${double.tryParse(amount_[index])?.toStringAsFixed(1) ?? 'N/A'}"),
                          _buildInfoRow(Icons.calendar_today, "From Date", datefrom_[index]),
                          _buildInfoRow(Icons.calendar_today, "To Date", dateto_[index]),
                          _buildInfoRow(Icons.check_circle, "Status", status_[index], isStatus: true),
                          _buildInfoRow(Icons.location_on, "Place", time_[index]),
                          _buildInfoRow(Icons.access_time, "Time", "${sname_[index]} - ${tname_[index]}"),

                          const SizedBox(height: 12),

                          // Accept and Cancel buttons
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  icon: const Icon(Icons.check, color: Colors.white),
                                  label: const Text("Accept"),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                  ),
                                  onPressed: () async {
                                    SharedPreferences sh = await SharedPreferences.getInstance();
                                    String url = sh.getString('url') ?? "";
                                    String lid = sh.getString('lid') ?? "";
                                    String pid = sid_[index].toString();
                                    final urls = Uri.parse('$url/accept_request_short');

                                    try {
                                      final response = await http.post(urls, body: {'lid': lid, 'id': pid});
                                      var responseBody = jsonDecode(response.body);

                                      if (response.statusCode == 200 && responseBody['status'] == 'ok') {
                                        Fluttertoast.showToast(msg: 'Accepted');
                                      } else {
                                        Fluttertoast.showToast(msg: responseBody['message'] ?? 'Unknown error');
                                      }
                                    } catch (e) {
                                      Fluttertoast.showToast(msg: 'Error: ${e.toString()}');
                                    }
                                  },
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: ElevatedButton.icon(
                                  icon: const Icon(Icons.cancel, color: Colors.white),
                                  label: const Text("Cancel"),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                  ),
                                  onPressed: () {
                                    cancelRequest(context, sid_[index], index);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}



// Flexible(
//   flex: 1,
//   child: ElevatedButton(
//     onPressed: () async {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String url = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String pid = sid_[index].toString();
//       final urls = Uri.parse('$url/accept_request_short');
//
//       try {
//         final response = await http.post(urls, body: {
//           'lid': lid,
//           'id': pid,
//         });
//
//         if (response.statusCode == 200) {
//           var responseBody = jsonDecode(response.body);
//           String status = responseBody['status'];
//
//           if (status == 'ok') {
//             Fluttertoast.showToast(msg: 'Accepted');
//           } else {
//             // Show specific error messages
//             String errorMessage = responseBody['message'] ?? 'Unknown error';
//             Fluttertoast.showToast(msg: errorMessage);
//           }
//         } else {
//           Fluttertoast.showToast(msg: 'Network Error');
//         }
//       } catch (e) {
//         Fluttertoast.showToast(msg: 'Error: ${e.toString()}');
//       }
//     },
//     style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
//     child: Text("Accept"),
//   ),
// ),

// Flexible(
//   flex: 1,
//   child: ElevatedButton(
//     onPressed: () async {
//       SharedPreferences sh =
//       await SharedPreferences.getInstance();
//       String url = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String pid = sid_[index].toString();
//       final urls = Uri.parse('$url/accept_request_short');
//       try {
//         final response = await http.post(urls, body: {
//           'lid': lid,
//           'id': pid,
//         });
//         if (response.statusCode == 200) {
//           String status =
//           jsonDecode(response.body)['status'];
//           if (status == 'ok') {
//             Fluttertoast.showToast(msg: 'Accepted');
//             // Navigator.push(
//             //   context,
//             //   MaterialPageRoute(
//             //     builder: (context) =>
//             //         view_orders(title: '',),
//             //   ),
//             // );
//           } else {
//             Fluttertoast.showToast(msg: 'Already Exists...!');
//           }
//         } else {
//           Fluttertoast.showToast(
//               msg: 'Network Error');
//         }
//       } catch (e) {
//         Fluttertoast.showToast(msg: e.toString());
//       }
//     },
//     style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.redAccent
//     ),
//     // child: Text('Approve',style: TextStyle(color: Colors.greenAccent)),
//     child: Text("Accept"),
//
//
//   ),
// ),

