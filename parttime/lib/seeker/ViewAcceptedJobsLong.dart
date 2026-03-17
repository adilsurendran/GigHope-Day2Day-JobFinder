import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;

class SeekerviewacceptedLong extends StatefulWidget {
  const SeekerviewacceptedLong({super.key});

  @override
  _SeekerviewacceptedLongState createState() => _SeekerviewacceptedLongState();
}

class _SeekerviewacceptedLongState extends State<SeekerviewacceptedLong> {
  List<String> sid_ = [];
  List<String> sname_ = [];
  List<String> tname_ = [];
  List<String> date_ = [];
  List<String> time_ = [];
  List<String> sts_ = [];
  List<String> datefrom_ = [];
  List<String> dateto_ = [];
  List<String> status_ = [];
  List<String> jobdescription_ = [];
  List<String> plogo_ = [];
  List<String> pname_ = [];

  @override
  void initState() {
    super.initState();
    viewLongterm();
  }

  Future<void> viewLongterm() async {
    List<String> sid = [];
    List<String> sname = [];
    List<String> tname = [];
    List<String> date = [];
    List<String> time = [];
    List<String> sts = [];
    List<String> datefrom = [];
    List<String> dateto = [];
    List<String> status = [];
    List<String> jobdescription = [];
    List<String> plogo = [];
    List<String> pname = [];

    try {
      final pref = await SharedPreferences.getInstance();
      String? ip = pref.getString("url");
      String? lid = pref.getString("lid");

      if (ip == null || lid == null) {
        Fluttertoast.showToast(msg: "Error: Missing saved preferences.");
        return;
      }

      String url = "$ip/seeker_view_acceptedjobs_long";
      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);

      if (jsondata["status"] != "ok") {
        Fluttertoast.showToast(msg: "Failed to load jobs");
        return;
      }

      var arr = jsondata["data"];

      for (var item in arr) {
        sid.add(item['id'].toString());
        jobdescription.add(item['jobdescription']?.toString() ?? '');
        sname.add(item['jobtimefrom']?.toString() ?? '');
        tname.add(item['jobtimeto']?.toString() ?? '');
        date.add(item['salary']?.toString() ?? '');
        time.add(item['noof_vaccancy']?.toString() ?? '');
        sts.add(item['jobnumber']?.toString() ?? '');
        status.add(item['status']?.toString() ?? '');
        datefrom.add(item['datefrom']?.toString() ?? '');
        dateto.add(item['dateto']?.toString() ?? '');
        plogo.add("${pref.getString("imgurl2") ?? ''}${item['logo']?.toString() ?? ''}");
        pname.add(item['cname']?.toString() ?? '');
      }

      setState(() {
        sid_ = sid;
        sname_ = sname;
        tname_ = tname;
        date_ = date;
        time_ = time;
        sts_ = sts;
        status_ = status;
        datefrom_ = datefrom;
        dateto_ = dateto;
        jobdescription_ = jobdescription;
        plogo_ = plogo;
        pname_ = pname;
      });
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: ${e.toString()}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Jobs"),
        backgroundColor: Colors.blue, // AppBar background color
      ),
      body: Container(
        color: Colors.grey[100], // Off-white background
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListView.builder(
                physics: const BouncingScrollPhysics(),
                shrinkWrap: true,
                itemCount: sid_.length,
                itemBuilder: (BuildContext context, int index) {
                  return Card(
                    margin: const EdgeInsets.all(10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                    elevation: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Image.network(
                              plogo_[index],
                              height: 50,
                              width: 50,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return const Center(child: CircularProgressIndicator());
                              },
                            ),
                          ),
                          const SizedBox(height: 10),
                          _buildInfoRow("Company Name:", pname_[index]),
                          _buildInfoRow("From Date:", datefrom_[index]),
                          _buildInfoRow("To Date:", dateto_[index]),
                          _buildInfoRow("Status:", status_[index]),
                          _buildInfoRow("Job Description:", jobdescription_[index]),
                          _buildInfoRow("Salary:", date_[index]),
                          _buildInfoRow("No of Vaccanicies:", time_[index]),
                          // _buildInfoRow("jobnumber:", sts_[index]),
                          _buildInfoRow("Time from:", sname_[index]),
                          _buildInfoRow("Time to:", tname_[index]),
                          const SizedBox(height: 16),
                          // Center(
                          //   child: ElevatedButton(
                          //     onPressed: () => sendRequest(index),
                          //     child: Text('Request Now'),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))),
          Expanded(flex: 3, child: Text(value, maxLines: 2, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }

  Future<void> sendRequest(int index) async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String? url = sh.getString('url');
      if (url == null) {
        Fluttertoast.showToast(msg: "Error: Missing API URL.");
        return;
      }

      final uri = Uri.parse("$url/send_request");
      final response = await http.post(uri, body: {
        'lid': sh.getString("lid") ?? '',
        'vaccacyid': sid_[index],
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Request Sent Successfully');
        } else if (status == "exist") {
          Fluttertoast.showToast(msg: 'Already requested.');
        } else {
          Fluttertoast.showToast(msg: 'Request Failed');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: ${e.toString()}");
    }
  }
}

