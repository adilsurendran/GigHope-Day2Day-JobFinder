
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:parttime/demologin.dart';
import 'package:parttime/provider/ProviderViewLongterm.dart';
import 'package:parttime/providerviewrequest.dart';
import 'package:parttime/seeker/ViewLongtermjobs.dart';
import 'package:parttime/seeker/Wallet.dart';
import 'package:parttime/seeker/seeker_profile.dart';
import 'package:parttime/seeker/view_interview_details.dart';
import 'package:parttime/seeker/view_salary_details.dart';
import 'package:parttime/seeker/viewrequestedjobs.dart';
import 'package:parttime/seeker/wallet_new.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:http/http.dart' as http;

import 'Appfeedback_seeker.dart';
import 'Wallet_payment.dart';
import 'ViewAcceptedJobs.dart';
import 'Workhour_details.dart';
import 'interview_new.dart';
void main() {
  runApp(const SeekerHomeone());
}

class SeekerHomeone extends StatelessWidget {
  const SeekerHomeone({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GIGHOPE',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Roboto',
      ),
      home: const GigifyHomePage(),
    );
  }
}

class GigifyHomePage extends StatefulWidget {
  const GigifyHomePage({super.key});

  @override
  _GigifyHomePageState createState() => _GigifyHomePageState();
}

class _GigifyHomePageState extends State<GigifyHomePage> {
  int _currentIndex = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    senddata();

  }







  String name='name';
  String phone='phone';
  String email='email';
  String place='place';
  String photo='photo';


  final List<Widget> _pages = [
    const HomeScreen(),
    const Center(child: Text('Notifications Page')),
    const Center(child: Text('Wallet Page')),
    const Center(child: Text('Profile Page')),
  ];





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 4,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: const Text('GIGHOPE', style: TextStyle(color: Colors.white)),
        // actions: [
        //   Icon(Icons.search, color: Colors.black),
        //   SizedBox(width: 16),
        //   Icon(Icons.location_on, color: Colors.black),
        //   SizedBox(width: 16),
        // ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 40.0, left: 16, right: 16),
              child: Column(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(photo),
                    radius: 40,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.list, color: Colors.black),
              title: const Text('Your Current Requests'),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text("Select Type"),
                      content: const Text("Select Short Term or Long Term."),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop(); // Close the dialog
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ViewRequestedJobs(title: 'Short Term'),
                              ),
                            );
                          },
                          child: const Text("Short Term"),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop(); // Close the dialog
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const viewrequestedlongterm(title: '',), // Replace with the actual long-term page
                              ),
                            );
                          },
                          child: const Text("Long Term"),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.account_balance_wallet, color: Colors.black),
              title: const Text('Wallet'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const WalletPageNew()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.timer, color: Colors.black),
              title: const Text('Weekly Time Remaining'),

                onTap: () async {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  String? jobSeekerId = prefs.getString('lid'); // Retrieve as String

                  if (jobSeekerId != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WorkHoursPage(jobSeekerId: jobSeekerId),
                      ),
                    );
                  } else {
                    // Handle case where jobSeekerId is null
                    print("No jobSeekerId found in SharedPreferences");
                  }
                }
            ),
            ListTile(
              leading: const Icon(Icons.attach_money, color: Colors.black),
              title: const Text('Salary'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SeekerSalaryDetails()),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.business_center, color: Colors.black),
              title: const Text('Interviews comming'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const InterviewDetailsPage(), // Replace with the actual long-term page
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.feedback, color: Colors.black),
              title: const Text('App feedback'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SeekerFeedbackPage(), // Replace with the actual long-term page
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.black),
              title: const Text('Profile'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Seeker_profile(title: ''), // Replace with the actual long-term page
                  ),
                );
              },
            ),


            ListTile(
              leading: const Icon(Icons.logout, color: Colors.black),
              title: const Text('Logout'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const login(), // Replace with the actual long-term page
                  ),
                );
              },
            ),



          ],
        ),
      ),


      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white, // Set the background color to black
        selectedItemColor: Colors.blue, // blue for selected item
        unselectedItemColor: Colors.blue[100], // Dimmed blue for unselected items
        type: BottomNavigationBarType.fixed, // Ensures background color is consistent
        currentIndex: _currentIndex,
        onTap: (int index) {
          setState(() {
            _currentIndex = index;
          });

          // Navigate based on the selected index with replacement
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const SeekerHomeone()),
            );
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const SeekerviewacceptedShort()),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const WalletPageNew()),
            );
          } else if (index == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const Seeker_profile(title: '')),
            );
          }
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Wallet',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),



    );
  }

  void senddata()async{



    SharedPreferences sh=await SharedPreferences.getInstance();
    String url=sh.getString('url').toString();
    String lid=sh.getString('lid').toString();
    final urls=Uri.parse("$url/seeker_view_profile");
    try{
      final response=await http.post(urls,body:{
        'lid':lid,
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status=='ok') {






          setState(() {
            email=jsonDecode(response.body)['email'].toString();
            name=jsonDecode(response.body)['name'].toString();
            phone=jsonDecode(response.body)['phone'].toString();
            place=jsonDecode(response.body)['place'].toString();



            photo=sh.getString('imgurl2').toString()+jsonDecode(response.body)['photo'];







          });

        }else {
          Fluttertoast.showToast(msg: 'Not Found');
        }
      }
      else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    }
    catch (e){
      Fluttertoast.showToast(msg: e.toString());
    }

  }

}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedJobType = "Short-Term";

_HomeScreenState(){
  view_longterm();
}
  void _showCustomAmountDialog(BuildContext context, Function(String) onSubmit) {
    TextEditingController amountController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)), // Rounded corners
          title: const Row(
            children: [
              Icon(Icons.attach_money, color: Colors.green),
              SizedBox(width: 8),
              Text("Enter Amount"),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: "Enter amount",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.money),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Please enter a valid amount.",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(color: Colors.red)),
            ),
            ElevatedButton(
              onPressed: () {
                String amount = amountController.text.trim();
                if (amount.isNotEmpty && double.tryParse(amount) != null) {
                  Navigator.pop(context); // Close the dialog
                  onSubmit(amount); // Send the amount to the server
                } else {
                  Fluttertoast.showToast(msg: "Enter a valid amount");
                }
              },
              child: const Text("Submit"),
            ),
          ],
        );
      },
    );
  }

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
  List<String> plogo_ = <String>[];
  List<String> pname_ = <String>[];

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
    List<String> plogo = <String>[];
    List<String> pname = <String>[];


    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();

      String url = "$ip/seekerview_shortjobs";
      var data = await http.post(Uri.parse(url), body: {
        'lid': lid,
        'lon': pref.getString("lon").toString(),
        'lat': pref.getString("lat").toString(),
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
        time.add(arr[i]['noof_vaccancy']?.toString() ?? '');  // Ensure no null values
        sts.add(arr[i]['jobnumber']?.toString() ?? '');  // Ensure no null values
        status.add(arr[i]['status']?.toString() ?? '');  // Ensure no null values
        datefrom.add(arr[i]['datefrom']?.toString() ?? '');  // Ensure no null values
        dateto.add(arr[i]['dateto']?.toString() ?? '');  // Ensure no null values
        plogo.add(pref.getString("imgurl2").toString()+arr[i]['logo']!.toString() ?? '');
        pname.add(arr[i]['cname']?.toString() ?? '');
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
        plogo_ = plogo;
        pname_ = pname;
      });
    } catch (e) {
      print("Error ------------------- $e");
    }
  }

  TextEditingController amountController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Available jobs near you!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                ChoiceChip(
                  label: const Text("Short-Term"),
                  selected: _selectedJobType == "Short-Term",
                  onSelected: (bool isSelected) {
                    setState(() {
                      _selectedJobType = "Short-Term";
                    });
                  },
                  selectedColor: Colors.white,
                  labelStyle: TextStyle(
                    color: _selectedJobType == "Short-Term"
                        ? Colors.blue
                        : Colors.black,
                  ),
                ),
                const SizedBox(width: 10),
                ChoiceChip(
                  label: const Text("Long-Term"),
                  selected: _selectedJobType == "Long-Term",
                  onSelected: (bool isSelected) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const viewlongtermseeker(title: '',)),
                  );
                    // setState(() {
                    //   _selectedJobType = "Long-Term";
                    // });
                  },
                  selectedColor: Colors.white,
                  labelStyle: TextStyle(
                    color: _selectedJobType == "Short-Term"
                        ? Colors.blue
                        : Colors.black,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            // ListView builder added here
            // ListView.builder(
            //   physics: BouncingScrollPhysics(),
            //   shrinkWrap: true, // Ensures it takes only required height
            //   itemCount: sid_.length,
            //   itemBuilder: (BuildContext context, int index) {
            //     return ListTile(
            //       onLongPress: () {
            //         print("Long press on index $index");
            //       },
            //       title: Padding(
            //         padding: const EdgeInsets.all(4.0),
            //         child: Column(
            //           children: [
            //             Container(
            //               width: MediaQuery.of(context).size.width,
            //               child: Card(
            //                 clipBehavior: Clip.antiAliasWithSaveLayer,
            //                 child: Column(
            //                   children: [
            //                     SizedBox(height: 16),
            //                     // Your existing rows for job details
            //                     // Example:
            //
            //                     Row(
            //                       children: [
            //                         SizedBox(width: 10),
            //                         Flexible(
            //                           flex: 2,
            //                           child: Text(
            //                             "Logo: ",
            //                             style: TextStyle(fontWeight: FontWeight.bold),
            //                           ),
            //                         ),
            //                         Flexible(
            //                           flex: 3,
            //                           child: Image.network(
            //                             plogo_[index], // The URL of the logo image
            //                             height: 50, // Set desired height
            //                             width: 50, // Set desired width
            //                             fit: BoxFit.contain, // Adjust image to fit within the dimensions
            //                             errorBuilder: (context, error, stackTrace) => Icon(Icons.error), // Placeholder for errors
            //                             loadingBuilder: (context, child, loadingProgress) {
            //                               if (loadingProgress == null) {
            //                                 return child; // Image loaded successfully
            //                               }
            //                               return Center(
            //                                 child: CircularProgressIndicator(
            //                                   value: loadingProgress.expectedTotalBytes != null
            //                                       ? loadingProgress.cumulativeBytesLoaded /
            //                                       loadingProgress.expectedTotalBytes!
            //                                       : null, // Show loading progress
            //                                 ),
            //                               );
            //                             },
            //                           ),
            //                         ),
            //                       ],
            //                     ),
            //
            //                     SizedBox(height: 16),
            //                     Row(
            //                       children: [
            //                         SizedBox(width: 10),
            //                         Flexible(
            //                           flex: 2,
            //                           child: Text(
            //                             "Company Name: ",
            //                             style: TextStyle(fontWeight: FontWeight.bold),
            //                           ),
            //                         ),
            //                         Flexible(flex: 3, child: Text(pname_[index])),
            //                       ],
            //                     ),
            //                     SizedBox(height: 16),
            //                     Row(
            //                       children: [
            //                         SizedBox(width: 10),
            //                         Flexible(
            //                           flex: 2,
            //                           child: Text(
            //                             "From Date: ",
            //                             style: TextStyle(fontWeight: FontWeight.bold),
            //                           ),
            //                         ),
            //                         Flexible(flex: 3, child: Text(datefrom_[index])),
            //                       ],
            //                     ),
            //                     SizedBox(height: 16),
            //                     Row(
            //                       children: [
            //                         SizedBox(width: 10),
            //                         Flexible(
            //                           flex: 2,
            //                           child: Text(
            //                             "To Date: ",
            //                             style: TextStyle(fontWeight: FontWeight.bold),
            //                           ),
            //                         ),
            //                         Flexible(flex: 3, child: Text(dateto_[index])),
            //                       ],
            //                     ),
            //                     SizedBox(height: 16),
            //                     Row(
            //                       children: [
            //                         SizedBox(width: 10),
            //                         Flexible(
            //                           flex: 2,
            //                           child: Text(
            //                             "Status: ",
            //                             style: TextStyle(fontWeight: FontWeight.bold),
            //                           ),
            //                         ),
            //                         Flexible(flex: 3, child: Text(status_[index])),
            //                       ],
            //                     ),
            //                     SizedBox(height: 16),
            //                     Row(
            //                       children: [
            //                         SizedBox(width: 10),
            //                         Flexible(
            //                           flex: 2,
            //                           child: Text(
            //                             "Job Description: ",
            //                             style: TextStyle(fontWeight: FontWeight.bold),
            //                           ),
            //                         ),
            //                         // Flexible to ensure job description text doesn't overflow
            //                         Flexible(
            //                           flex: 3,
            //                           child: Text(
            //                             jobdescription_[index],
            //                             maxLines: 3, // Limit the number of lines to avoid overflow
            //                             overflow: TextOverflow.ellipsis, // Truncate if too long
            //                           ),
            //                         ),
            //                       ],
            //                     ),
            //                     SizedBox(height: 16),
            //                     Row(
            //                       children: [
            //                         SizedBox(width: 10),
            //                         Flexible(
            //                           flex: 2,
            //                           child: Text(
            //                             "Salary: ",
            //                             style: TextStyle(fontWeight: FontWeight.bold),
            //                           ),
            //                         ),
            //                         Flexible(flex: 3, child: Text(date_[index])),
            //                       ],
            //                     ),
            //                     SizedBox(height: 16),
            //                     Row(
            //                       children: [
            //                         SizedBox(width: 10),
            //                         Flexible(
            //                           flex: 2,
            //                           child: Text(
            //                             "No of vaccancies: ",
            //                             style: TextStyle(fontWeight: FontWeight.bold),
            //                           ),
            //                         ),
            //                         Flexible(flex: 3, child: Text(time_[index])),
            //                       ],
            //                     ),
            //                     // SizedBox(height: 16),
            //                     // Row(
            //                     //   children: [
            //                     //     SizedBox(width: 10),
            //                     //     Flexible(
            //                     //       flex: 2,
            //                     //       child: Text(
            //                     //         "job number: ",
            //                     //         style: TextStyle(fontWeight: FontWeight.bold),
            //                     //       ),
            //                     //     ),
            //                     //     Flexible(flex: 3, child: Text(sts_[index])),
            //                     //   ],
            //                     // ),
            //                     SizedBox(height: 16),
            //                     Row(
            //                       children: [
            //                         SizedBox(width: 10),
            //                         Flexible(
            //                           flex: 2,
            //                           child: Text(
            //                             "Time from: ",
            //                             style: TextStyle(fontWeight: FontWeight.bold),
            //                           ),
            //                         ),
            //                         Flexible(flex: 3, child: Text(sname_[index])),
            //                       ],
            //                     ),
            //                     SizedBox(height: 16),
            //                     Row(
            //                       children: [
            //                         SizedBox(width: 10),
            //                         Flexible(
            //                           flex: 2,
            //                           child: Text(
            //                             "Time to: ",
            //                             style: TextStyle(fontWeight: FontWeight.bold),
            //                           ),
            //                         ),
            //                         Flexible(flex: 3, child: Text(tname_[index])),
            //                       ],
            //                     ),
            //
            //
            //
            //
            //
            //                     ElevatedButton(
            //                       onPressed: () async {
            //                         SharedPreferences sh = await SharedPreferences.getInstance();
            //                         String url = sh.getString('url').toString();
            //                         final urls = Uri.parse(url + "/send_request"); // API endpoint
            //
            //                         _showCustomAmountDialog(context, (String amount) async {
            //                           try {
            //                             final response = await http.post(
            //                               urls,
            //                               body: {
            //                                 'lid': sh.getString("lid").toString(),
            //                                 'vaccacyid': sid_[index].toString(),
            //                                 'type': 'short',
            //                                 'amount': amount, // Sending amount to server
            //                               },
            //                             );
            //
            //                             if (response.statusCode == 200) {
            //                               String statusx = jsonDecode(response.body)['status'];
            //                               if (statusx == 'ok') {
            //                                 Fluttertoast.showToast(msg: 'Success');
            //                                 Navigator.push(
            //                                   context,
            //                                   MaterialPageRoute(builder: (context) => ViewRequestedJobs(title: '',)),
            //                                 );
            //                               } else if (statusx == "exist") {
            //                                 Fluttertoast.showToast(msg: 'Already requested.');
            //                               } else {
            //                                 Fluttertoast.showToast(msg: 'Invalid request');
            //                               }
            //                             } else {
            //                               Fluttertoast.showToast(msg: 'Network Error');
            //                             }
            //                           } catch (e) {
            //                             Fluttertoast.showToast(msg: e.toString());
            //                           }
            //                         });
            //                       },
            //                       child: Text('Request Now'),
            //                     ),
            //
            //
            //                   ],
            //                 ),
            //                 shape: RoundedRectangleBorder(
            //                   borderRadius: BorderRadius.circular(10.0),
            //                 ),
            //                 elevation: 5,
            //                 margin: EdgeInsets.all(10),
            //               ),
            //             ),
            //           ],
            //         ),
            //       ),
            //     );
            //   },
            // ),

          //   listview chatgpt new
          //   ListView.builder(
          //     physics: BouncingScrollPhysics(),
          //     shrinkWrap: true, // Ensures it takes only the required height
          //     itemCount: sid_.length,
          //     itemBuilder: (BuildContext context, int index) {
          //       return Padding(
          //         padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          //         child: Card(
          //           shape: RoundedRectangleBorder(
          //             borderRadius: BorderRadius.circular(12.0),
          //           ),
          //           elevation: 4,
          //           child: InkWell(
          //             borderRadius: BorderRadius.circular(12.0),
          //             onLongPress: () {
          //               print("Long press on index $index");
          //             },
          //             child: Padding(
          //               padding: const EdgeInsets.all(16.0),
          //               child: Column(
          //                 crossAxisAlignment: CrossAxisAlignment.start,
          //                 children: [
          //                   // Header: Company Name on the left (bold) and Logo on the right
          //                   Row(
          //                     children: [
          //                       Expanded(
          //                         child: Text(
          //                           pname_[index],
          //                           style: TextStyle(
          //                             fontSize: 20,
          //                             fontWeight: FontWeight.bold,
          //                           ),
          //                         ),
          //                       ),
          //                       SizedBox(width: 16),
          //                       ClipRRect(
          //                         borderRadius: BorderRadius.circular(8.0),
          //                         child: Image.network(
          //                           plogo_[index], // The URL of the logo image
          //                           height: 60, // Set desired height
          //                           width: 60, // Set desired width
          //                           fit: BoxFit.cover,
          //                           errorBuilder: (context, error, stackTrace) =>
          //                               Icon(Icons.error, size: 60),
          //                           loadingBuilder: (context, child, progress) {
          //                             if (progress == null) return child;
          //                             return Container(
          //                               height: 60,
          //                               width: 60,
          //                               alignment: Alignment.center,
          //                               child: CircularProgressIndicator(
          //                                 value: progress.expectedTotalBytes != null
          //                                     ? progress.cumulativeBytesLoaded /
          //                                     progress.expectedTotalBytes!
          //                                     : null,
          //                               ),
          //                             );
          //                           },
          //                         ),
          //                       ),
          //                     ],
          //                   ),
          //                   SizedBox(height: 16),
          //                   // Date Information
          //                   Row(
          //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //                     children: [
          //                       Row(
          //                         children: [
          //                           Icon(Icons.date_range, size: 16, color: Colors.grey[600]),
          //                           SizedBox(width: 4),
          //                           Text(
          //                             "From: ${datefrom_[index]}",
          //                             style: TextStyle(color: Colors.grey[700]),
          //                           ),
          //                         ],
          //                       ),
          //                       Row(
          //                         children: [
          //                           Icon(Icons.date_range, size: 16, color: Colors.grey[600]),
          //                           SizedBox(width: 4),
          //                           Text(
          //                             "To: ${dateto_[index]}",
          //                             style: TextStyle(color: Colors.grey[700]),
          //                           ),
          //                         ],
          //                       ),
          //                     ],
          //                   ),
          //                   SizedBox(height: 12),
          //                   // Job Status
          //                   Row(
          //                     children: [
          //                       Icon(Icons.info_outline, size: 16, color: Colors.grey[600]),
          //                       SizedBox(width: 4),
          //                       Text(
          //                         "Status: ${status_[index]}",
          //                         style: TextStyle(color: Colors.grey[700]),
          //                       ),
          //                     ],
          //                   ),
          //                   SizedBox(height: 12),
          //                   // Job Description
          //                   Text(
          //                     jobdescription_[index],
          //                     maxLines: 3,
          //                     overflow: TextOverflow.ellipsis,
          //                     style: TextStyle(fontSize: 16, color: Colors.black87),
          //                   ),
          //                   SizedBox(height: 12),
          //                   // Salary and Vacancies
          //                   Row(
          //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //                     children: [
          //                       Row(
          //                         children: [
          //                           Icon(Icons.attach_money, size: 16, color: Colors.green[700]),
          //                           SizedBox(width: 4),
          //                           Text(
          //                             "Salary: ${date_[index]}",
          //                             style: TextStyle(
          //                               color: Colors.green[700],
          //                               fontWeight: FontWeight.bold,
          //                             ),
          //                           ),
          //                         ],
          //                       ),
          //                       Row(
          //                         children: [
          //                           Icon(Icons.people, size: 16, color: Colors.blue[700]),
          //                           SizedBox(width: 4),
          //                           Text(
          //                             "Vacancies: ${time_[index]}",
          //                             style: TextStyle(
          //                               color: Colors.blue[700],
          //                               fontWeight: FontWeight.bold,
          //                             ),
          //                           ),
          //                         ],
          //                       ),
          //                     ],
          //                   ),
          //                   SizedBox(height: 12),
          //                   // Timing Information
          //                   Row(
          //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //                     children: [
          //                       Row(
          //                         children: [
          //                           Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
          //                           SizedBox(width: 4),
          //                           Text(
          //                             "From: ${sname_[index]}",
          //                             style: TextStyle(color: Colors.grey[700]),
          //                           ),
          //                         ],
          //                       ),
          //                       Row(
          //                         children: [
          //                           Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
          //                           SizedBox(width: 4),
          //                           Text(
          //                             "To: ${tname_[index]}",
          //                             style: TextStyle(color: Colors.grey[700]),
          //                           ),
          //                         ],
          //                       ),
          //                     ],
          //                   ),
          //                   SizedBox(height: 16),
          //                   // Request Button
          //                   SizedBox(
          //                     width: double.infinity,
          //                     child: ElevatedButton(
          //                       onPressed: () async {
          //                         SharedPreferences sh = await SharedPreferences.getInstance();
          //                         String url = sh.getString('url').toString();
          //                         final urls = Uri.parse(url + "/send_request"); // API endpoint
          //
          //                         _showCustomAmountDialog(context, (String amount) async {
          //                           try {
          //                             final response = await http.post(
          //                               urls,
          //                               body: {
          //                                 'lid': sh.getString("lid").toString(),
          //                                 'vaccacyid': sid_[index].toString(),
          //                                 'type': 'short',
          //                                 'amount': amount, // Sending amount to server
          //                               },
          //                             );
          //
          //                             if (response.statusCode == 200) {
          //                               String statusx = jsonDecode(response.body)['status'];
          //                               if (statusx == 'ok') {
          //                                 Fluttertoast.showToast(msg: 'Success');
          //                                 Navigator.push(
          //                                   context,
          //                                   MaterialPageRoute(
          //                                       builder: (context) => ViewRequestedJobs(title: '')),
          //                                 );
          //                               } else if (statusx == "exist") {
          //                                 Fluttertoast.showToast(msg: 'Already requested.');
          //                               } else {
          //                                 Fluttertoast.showToast(msg: 'Invalid request');
          //                               }
          //                             } else {
          //                               Fluttertoast.showToast(msg: 'Network Error');
          //                             }
          //                           } catch (e) {
          //                             Fluttertoast.showToast(msg: e.toString());
          //                           }
          //                         });
          //                       },
          //                       child: Text('Request Now'),
          //                       style: ElevatedButton.styleFrom(
          //                         padding: EdgeInsets.symmetric(vertical: 12),
          //                         textStyle: TextStyle(fontSize: 16),
          //                       ),
          //                     ),
          //                   ),
          //                 ],
          //               ),
          //             ),
          //           ),
          //         ),
          //       );
          //     },
          //   )

            ListView.builder(
              physics: const BouncingScrollPhysics(),
              shrinkWrap: true, // Ensures it takes only the required height
              itemCount: sid_.length,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    elevation: 4,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12.0),
                      onLongPress: () {
                        print("Long press on index $index");
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header: Logo on the left and Company Name (bold) on the right
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8.0),
                                  child: Image.network(
                                    plogo_[index], // The URL of the logo image
                                    height: 60, // Set desired height
                                    width: 60, // Set desired width
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) =>
                                        const Icon(Icons.error, size: 60),
                                    loadingBuilder: (context, child, progress) {
                                      if (progress == null) return child;
                                      return Container(
                                        height: 60,
                                        width: 60,
                                        alignment: Alignment.center,
                                        child: CircularProgressIndicator(
                                          value: progress.expectedTotalBytes != null
                                              ? progress.cumulativeBytesLoaded /
                                              progress.expectedTotalBytes!
                                              : null,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Text(
                                    pname_[index],
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // Job Description
                            Text(
                              jobdescription_[index],
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 16, color: Colors.black87),
                            ),
                            const SizedBox(height: 12),
                            // Date Information
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.date_range, size: 16, color: Colors.grey[600]),
                                    const SizedBox(width: 4),
                                    Text(
                                      "From: ${datefrom_[index]}",
                                      style: TextStyle(color: Colors.grey[700]),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.date_range, size: 16, color: Colors.grey[600]),
                                    const SizedBox(width: 4),
                                    Text(
                                      "To: ${dateto_[index]}",
                                      style: TextStyle(color: Colors.grey[700]),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // Time Information
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                                    const SizedBox(width: 4),
                                    Text(
                                      "From: ${sname_[index]}",
                                      style: TextStyle(color: Colors.grey[700]),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                                    const SizedBox(width: 4),
                                    Text(
                                      "To: ${tname_[index]}",
                                      style: TextStyle(color: Colors.grey[700]),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // Salary Information
                            Row(
                              children: [
                                Icon(Icons.attach_money, size: 16, color: Colors.green[700]),
                                const SizedBox(width: 4),
                                Text(
                                  "Salary: ${date_[index]}",
                                  style: TextStyle(
                                    color: Colors.green[700],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // Vacancies Information
                            Row(
                              children: [
                                Icon(Icons.people, size: 16, color: Colors.blue[700]),
                                const SizedBox(width: 4),
                                Text(
                                  "Vacancies: ${time_[index]}",
                                  style: TextStyle(
                                    color: Colors.blue[700],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // Job Status
                            Row(
                              children: [
                                Icon(Icons.info_outline, size: 16, color: Colors.grey[600]),
                                const SizedBox(width: 4),
                                Text(
                                  "Status: ${status_[index]}",
                                  style: TextStyle(color: Colors.grey[700]),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // Request Button
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () async {
                                  SharedPreferences sh = await SharedPreferences.getInstance();
                                  String url = sh.getString('url').toString();
                                  final urls = Uri.parse("$url/send_request"); // API endpoint

                                  _showCustomAmountDialog(context, (String amount) async {
                                    try {
                                      final response = await http.post(
                                        urls,
                                        body: {
                                          'lid': sh.getString("lid").toString(),
                                          'vaccacyid': sid_[index].toString(),
                                          'type': 'short',
                                          'amount': amount, // Sending amount to server
                                        },
                                      );

                                      if (response.statusCode == 200) {
                                        String statusx = jsonDecode(response.body)['status'];
                                        if (statusx == 'ok') {
                                          Fluttertoast.showToast(msg: 'Success');
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => const ViewRequestedJobs(title: ''),
                                            ),
                                          );
                                        } else if (statusx == "exist") {
                                          Fluttertoast.showToast(msg: 'Already requested.');
                                        } else {
                                          Fluttertoast.showToast(msg: 'Invalid request');
                                        }
                                      } else {
                                        Fluttertoast.showToast(msg: 'Network Error');
                                      }
                                    } catch (e) {
                                      Fluttertoast.showToast(msg: e.toString());
                                    }
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue, // Blue button
                                  foregroundColor: Colors.white, // White text
                                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                ),

                                child: const Text('Request Now'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            )



          ],

        ),
      ),
    );
  }
}

class JobCard extends StatelessWidget {
  final String hotelName;
  final String price;
  final String jobDescription;
  final String salary;
  final String location;
  final String fromTime;
  final String toTime;
  final String fromDate;
  final String toDate;
  final String imageUrl;
  final String plogo;
  final String pname;

  const JobCard({super.key, 
    required this.hotelName,
    required this.price,
    required this.jobDescription,
    required this.salary,
    required this.location,
    required this.fromTime,
    required this.toTime,
    required this.fromDate,
    required this.toDate,
    required this.imageUrl,
    required this.plogo,
    required this.pname,

  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(imageUrl),
                  radius: 24,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    hotelName,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  price,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Job Description: $jobDescription'),
            Text('Salary: $salary'),
            Text('Location: $location'),
            Text('From Time: $fromTime'),
            Text('To Time: $toTime'),
            Text('From Date: $fromDate'),
            Text('To Date: $toDate'),
            Text('Logo: $plogo'),
            Text('Company Name: $pname'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text('Request'),
            ),
          ],
        ),
      ),
    );
  }


}
