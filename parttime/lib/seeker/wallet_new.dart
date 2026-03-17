//
//
//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'Wallet_payment.dart';
//
// class WalletPageNew extends StatefulWidget {
//   @override
//   _WalletPageNewState createState() => _WalletPageNewState();
// }
//
// class _WalletPageNewState extends State<WalletPageNew> {
//   double balance = 0.0; // Default balance
//
//   @override
//   void initState() {
//     super.initState();
//     fetchWalletBalance();
//   }
//
//   Future<void> fetchWalletBalance() async {
//     try {
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       String? lid = prefs.getString('lid'); // Get user login ID
//       String? ip = prefs.getString('url'); // Get server IP
//
//       if (lid == null || ip == null) {
//         throw "Missing login ID or server URL";
//       }
//
//       String url = ip+"/wallet_details"; // Django API endpoint
//       var response = await http.post(Uri.parse(url), body: {'lid': lid});
//
//       if (response.statusCode == 200) {
//         var jsonResponse = json.decode(response.body);
//         if (jsonResponse['status'] == 'ok') {
//           setState(() {
//             balance = double.parse(jsonResponse['amount'].toString());
//           });
//         } else {
//           throw "No wallet data available";
//         }
//       } else {
//         throw "Failed to connect to the server";
//       }
//     } catch (e) {
//       print("Error fetching wallet balance: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error fetching balance: $e")),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: Text("My Wallet"),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//         actions: [
//           IconButton(
//             icon: Icon(Icons.refresh),
//             onPressed: fetchWalletBalance, // Refresh wallet balance
//           )
//         ],
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(20),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Card(
//               elevation: 5,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(15),
//               ),
//               child: Container(
//                 padding: EdgeInsets.all(20),
//                 width: double.infinity,
//                 child: Column(
//                   children: [
//                     Text(
//                       "Wallet Balance",
//                       style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//                     ),
//                     SizedBox(height: 10),
//                     Text(
//                       "\$${balance.toStringAsFixed(2)}",
//                       style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.blue),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 30),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => Wallet_payment()),
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                     padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
//                   ),
//                   child: Text("Pay", style: TextStyle(fontSize: 18)),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class PaymentPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Make Payment")),
//       body: Center(child: Text("Payment Page (To be implemented)")),
//     );
//   }
// }
//
//

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'HomeSeeker.dart';
import 'ViewAcceptedJobs.dart';
import 'Wallet_payment.dart';

import 'Seeker_profile.dart';

class WalletPageNew extends StatefulWidget {
  const WalletPageNew({super.key});

  @override
  _WalletPageNewState createState() => _WalletPageNewState();
}

class _WalletPageNewState extends State<WalletPageNew> {
  double balance = 0.0; // Default balance
  int _currentIndex = 2; // Set to wallet tab index

  @override
  void initState() {
    super.initState();
    fetchWalletBalance();
  }

  Future<void> fetchWalletBalance() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? lid = prefs.getString('lid'); // Get user login ID
      String? ip = prefs.getString('url'); // Get server IP

      if (lid == null || ip == null) {
        throw "Missing login ID or server URL";
      }

      String url = "$ip/wallet_details"; // Django API endpoint
      var response = await http.post(Uri.parse(url), body: {'lid': lid});

      if (response.statusCode == 200) {
        var jsonResponse = json.decode(response.body);
        if (jsonResponse['status'] == 'ok') {
          setState(() {
            balance = double.parse(jsonResponse['amount'].toString());
          });
        } else {
          throw "No wallet data available";
        }
      } else {
        throw "Failed to connect to the server";
      }
    } catch (e) {
      print("Error fetching wallet balance: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error fetching balance: $e")),
      );
    }
  }

  Future<bool> _onWillPop() async {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const SeekerHomeone()), // Navigate to home page
    );
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop, // Handle back press
      child: Scaffold(
        appBar: AppBar(
          title: const Text("My Wallet"),
          centerTitle: true,
          backgroundColor: Colors.blue,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const SeekerHomeone()),
              );
            },
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: fetchWalletBalance, //
              // Refresh wallet balance
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  width: double.infinity,
                  child: Column(
                    children: [
                      const Text(
                        "Wallet Balance",
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "\$${balance.toStringAsFixed(2)}",
                        style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.blue),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Wallet_payment()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    ),
                    child: const Text("Pay", style: TextStyle(fontSize: 18)),
                  ),
                ],
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.white, // Set background color
          selectedItemColor: Colors.blue, // Blue for selected item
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
      ),
    );
  }
}

