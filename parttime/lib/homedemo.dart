import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:parttime/jobhistory.dart';
import 'package:parttime/jobhistoryLong.dart';
import 'package:parttime/provider/Appfeedback_provider.dart';
import 'package:parttime/provider/ProviderViewRequest.dart';
import 'package:parttime/provider/viewacceptedjobs_long.dart';
import 'package:parttime/provider/viewacceptedjobs_short.dart';
import 'package:parttime/providerviewrequest.dart';
import 'package:parttime/viewLongtermjob.dart';
import 'package:parttime/viewmyjobs.dart';
import 'demologin.dart';
import 'viewwwww.dart';
import 'addvaccancyShort.dart';
import 'addvaccancyLong.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {





  List<String> sid_ = <String>[];
  List<String> sname_ = <String>[];
  List<String> tname_ = <String>[];
  List<String> date_ = <String>[];
  List<String> time_ = <String>[];
  List<String> sts_ = <String>[];
  List<String> datefrom_ = <String>[];
  List<String> dateto_ = <String>[];
  List<String> status_ = <String>[];
  List<String> jobdescription_ = <String>[];
  List<String> experience_ = <String>[];
  List<String> qualification_ = <String>[];

  Future<void> view_longterm() async {
    List<String> sid = <String>[];
    List<String> sname = <String>[];
    List<String> tname = <String>[];
    List<String> date = <String>[];
    List<String> time = <String>[];
    List<String> sts = <String>[];
    List<String> datefrom = <String>[];
    List<String> dateto = <String>[];
    List<String> status = <String>[];
    List<String> jobdescription = <String>[];
    List<String> experience = <String>[];
    List<String> qualification = <String>[];

    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();

      String url = "$ip/viewlongjob";
      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);
      print(jsondata);
      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        sid.add(arr[i]['sid'].toString());  // Using the correct key for ID
        jobdescription.add(arr[i]['jobdescription']?.toString() ?? '');  // Ensure no null values
        sname.add(arr[i]['jobtimefrom']?.toString() ?? '');  // Ensure no null values
        tname.add(arr[i]['jobtimeto']?.toString() ?? '');  // Ensure no null values
        date.add(arr[i]['salary']?.toString() ?? '');  // Ensure no null values
        time.add(arr[i]['lattitude']?.toString() ?? '');  // Ensure no null values
        sts.add(arr[i]['longitude']?.toString() ?? '');  // Ensure no null values
        status.add(arr[i]['status']?.toString() ?? '');  // Ensure no null values
        datefrom.add(arr[i]['datefrom']?.toString() ?? '');  // Ensure no null values
        dateto.add(arr[i]['dateto']?.toString() ?? '');  // Ensure no null values
        experience.add(arr[i]['experience']?.toString() ?? '');  // Ensure no null values
        qualification.add(arr[i]['qualification']?.toString() ?? '');  // Ensure no null values
      }

      setState(() {
        sid_ = sid;
        sname_ = sname;
        tname_ = tname;
        status_ = status;
        date_ = date;
        time_ = time;
        sts_ = sts;
        datefrom_ = datefrom;
        dateto_ = dateto;
        jobdescription_ = jobdescription;
        experience_ = experience;
        qualification_ = qualification;
      });
    } catch (e) {
      print("Error ------------------- $e");
    }
  }


  Future<void> view_longterm_search(String type) async {
    List<String> sid = <String>[];
    List<String> sname = <String>[];
    List<String> tname = <String>[];
    List<String> date = <String>[];
    List<String> datefrom = <String>[];
    List<String> dateto = <String>[];
    List<String> status = <String>[];
    List<String> jobdescription = <String>[];


    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();

      String url = "$ip/view_short_long_home_search";
      var data = await http.post(Uri.parse(url), body: {
        'lid': lid,
        'type':type
      });
      var jsondata = json.decode(data.body);
      print(jsondata);
      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        sid.add(arr[i]['id'].toString());  // Using the correct key for ID
        jobdescription.add(arr[i]['jobdescription']?.toString() ?? '');  // Ensure no null values
        sname.add(arr[i]['jobtimefrom']?.toString() ?? '');  // Ensure no null values
        tname.add(arr[i]['jobtimeto']?.toString() ?? '');  // Ensure no null values
        date.add(arr[i]['salary']?.toString() ?? '');  // Ensure no null values
        status.add(arr[i]['status']?.toString() ?? '');  // Ensure no null values
        datefrom.add(arr[i]['datefrom']?.toString() ?? '');  // Ensure no null values
        dateto.add(arr[i]['dateto']?.toString() ?? '');  // Ensure no null values

      }

      setState(() {
        sid_ = sid;
        sname_ = sname;
        tname_ = tname;
        status_ = status;
        date_ = date;
        datefrom_ = datefrom;
        dateto_ = dateto;
        jobdescription_ = jobdescription;
      });
    } catch (e) {
      print("Error ------------------- $e");
    }
  }

  String? _selectedOption;
  String name = 'name';
  String phone = 'phone';
  String email = 'email';
  String place = 'place';
  String photo = 'photo';
  String post = 'pin';

  final List<Map<String, String>> cardValues = [
    {"title": "Jobs", "value": "24"},
    {"title": "Vacancies", "value": "12"},
    {"title": "Profiles", "value": "8"},
  ];


  int currentIndex = 0;
  late Timer _timer;
  String image = "";
  final double _sliderValue = 1.0;

  @override
  void initState() {
    super.initState();
    _startTimer();
    senddata();
    view_longterm();
  }

  void senddata() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    final urls = Uri.parse("$url/user_view_profile");
    try {
      final response = await http.post(urls, body: {
        'lid': lid,
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          setState(() {
            email = jsonDecode(response.body)['email'].toString();
            name = jsonDecode(response.body)['name'].toString();
            phone = jsonDecode(response.body)['phone'].toString();
            place = jsonDecode(response.body)['place'].toString();
            post = jsonDecode(response.body)['pin'].toString();
            photo = sh.getString('imgurl2').toString() +
                jsonDecode(response.body)['photo'];
          });

        } else {
          Fluttertoast.showToast(msg: 'Not Found');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      setState(() {
        currentIndex = (currentIndex + 1) % cardValues.length;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text("GIGHOPE"),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.orange, Colors.orangeAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const viewjobrequestfromuser(title: '',)),
                );
              },
            ),
          ],
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              DrawerHeader(
                decoration: const BoxDecoration(
                  color: Colors.orange,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.0),
                          image: DecorationImage(
                            image: NetworkImage(photo),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Welcome $name',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              _buildDrawerItem(Icons.dashboard, 'Home', () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              }),
              _buildDrawerItem(Icons.work, 'Edit jobs', () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text('Choose Short/Longterm'),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            leading: const Icon(Icons.work),
                            title: const Text('Shorterm'),
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const viewsts(title: '',)));
                            },
                          ),
                          ListTile(
                            leading: const Icon(Icons.work_history),
                            title: const Text('Longterm'),
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const viewlongterm(title: '',)));
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
              _buildDrawerItem(Icons.work_history, 'Job History', () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text('Choose Short/Longterm'),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            leading: const Icon(Icons.work),
                            title: const Text('Shorterm'),
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const JobHistory(title: '',)));
                            },
                          ),
                          ListTile(
                            leading: const Icon(Icons.work_history),
                            title: const Text('Longterm'),
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const JobHistory_Long(title: '',)));
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
              _buildDrawerItem(Icons.handshake_outlined, 'Accepted Short', () {


                Navigator.push(context, MaterialPageRoute(builder: (context) => const ViewAcceptedShort(title: '',)));
              }),
              _buildDrawerItem(Icons.handshake_outlined, 'Accepted Long', () {


                Navigator.push(context, MaterialPageRoute(builder: (context) => const ViewAcceptedLong(title: '',)));
              }),
              const Divider(),
              _buildDrawerItem(Icons.account_box, 'Profile', () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const viewmyprofile(title: '',)));
              }),
              _buildDrawerItem(Icons.account_box, 'App Feedback', () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const ProviderFeedbackPage()));
              }),
              const Divider(),
              _buildDrawerItem(Icons.exit_to_app, 'Logout', () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const login()));

              }),
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CarouselSlider.builder(
                  itemCount: cardValues.length,
                  itemBuilder: (context, index, realIndex) {
                    return _buildCard(
                      cardValues[index]["title"]!,
                      cardValues[index]["value"]!,
                    );
                  },
                  options: CarouselOptions(
                    height: 150,
                    enlargeCenterPage: true,
                    enableInfiniteScroll: true,
                    autoPlay: true,
                    aspectRatio: 16 / 9,
                    onPageChanged: (index, reason) {
                      setState(() {
                        currentIndex = index;
                      });
                    },
                  ),
                ),
              ),
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 16.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end, // Aligns the dropdown to the right
                  children: [
                    DropdownButton<String>(
                      value: _selectedOption,
                      hint: const Text('Select type'),
                      items: <String>['Short-term', 'Long-term']
                          .map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedOption = newValue;
                        });
                        // Perform the desired action based on the selection
                        if (newValue == 'Short-term') {
                          view_longterm_search("shortterm");
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (context) =>
                          //         ViewShortTerm(title: 'Short-term'),
                          //   ),
                          // );
                        } else if (newValue == 'Long-term') {
                          view_longterm_search("longterm");
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (context) =>
                          //         ViewLongTerm(title: 'Long-term'),
                          //   ),
                          // );
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),



          Padding(
                padding: const EdgeInsets.all(16.0),

                child: Container(
                  color: Colors.white,
                  height: 390,
                  child: ListView.builder(
                    itemCount: sid_.length, // Assuming all lists have the same length
                    itemBuilder: (context, index) {
                      return Card(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),

                        ),
                        elevation: 4,
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ListTile(
                                leading: const Icon(Icons.work, color: Colors.orange),
                                title: const Text( 
                                  "Job Description",
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                                subtitle: Text(
                                  jobdescription_[index],
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(color: Colors.black87),
                                ),
                              ),
                              const Divider(),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildInfoTile("From Date", datefrom_[index]),
                                  _buildInfoTile("To Date", dateto_[index]),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildInfoTile("Time From", sname_[index]),
                                  _buildInfoTile("Time To", tname_[index]),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildInfoTile("Status", status_[index]),
                                  _buildInfoTile("Salary", date_[index]),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                ),




          )


            ],
          ),
        ),

        bottomNavigationBar: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          color: Colors.white,
          elevation: 10,
          child: Container(
            height: 70,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Home Button
                IconButton(
                  icon: const Icon(Icons.home, color: Colors.orange, size: 30),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
                  },
                ),

                // Center Floating Action Button
                const SizedBox(width: 50), // Space for floating button

                // Profile Button
                IconButton(
                  icon: const Icon(Icons.person_outline, color: Colors.orange, size: 30),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const viewmyprofile(title: '',)));
                  },
                ),
              ],
            ),
          ),
        ),

// Floating Action Button
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  title: const Text(
                    'Choose Short/Long-term',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: const Icon(Icons.work, color: Colors.orange),
                        title: const Text('Short-term'),
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const Add_Vaccancy_Short()));
                        },
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.work_history, color: Colors.orange),
                        title: const Text('Long-term'),
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const Add_Vaccancy_Long()));
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          },
          backgroundColor: Colors.orange,
          elevation: 10,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
          child: const Icon(Icons.add, size: 32, color: Colors.white),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      ),
    );
  }

  Widget _buildInfoTile(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.grey[700]),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 14, color: Colors.black),
        ),
      ],
    );
  }


  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.orange, size: 30), // Icon in orange
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold, // Bold text
          color: Colors.black, // Text color black
        ),
      ),
      onTap: onTap,
    );
  }


  Widget _buildCard(String title, String value) {
    return Container(
      width: MediaQuery.of(context).size.width * _sliderValue,
      height: 150,
      decoration: BoxDecoration(
        color: Colors.orange[200],
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.orange[900],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(fontSize: 16, color: Colors.orange[800]),
          ),
        ],
      ),
    );
  }

  Widget _buildJobDetailCard(String jobTitle, String experience, String salary, String description, String jobType) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              jobTitle,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange[800]),
            ),
            const SizedBox(height: 8),
            Text(
              "Experience: $experience",
              style: TextStyle(fontSize: 16, color: Colors.orange[600]),
            ),
            const SizedBox(height: 8),
            Text(
              "Salary: $salary",
              style: TextStyle(fontSize: 16, color: Colors.orange[600]),
            ),
            const SizedBox(height: 8),
            Text(
              "Job Type: $jobType",
              style: TextStyle(fontSize: 16, color: Colors.orange[600]),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: TextStyle(fontSize: 14, color: Colors.orange[500]),
            ),
          ],
        ),
      ),
    );
  }
}

