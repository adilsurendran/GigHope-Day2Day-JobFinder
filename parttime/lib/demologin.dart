
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:parttime/provider/providerregistration.dart';
// import 'package:parttime/seeker/HomeSeeker.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:http/http.dart' as http;
//
// import 'forgotpassword.dart';
// import 'seeker/Registration.dart';
// import 'homedemo.dart';
//
// class login extends StatefulWidget {
//   const login({super.key});
//
//   @override
//   State<login> createState() => _loginState();
// }
//
// class _loginState extends State<login> {
//   final TextEditingController usernameController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.teal, Colors.white],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: SafeArea(
//           child: Center(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     // App Logo
//                     const Icon(
//                       Icons.work_outline,
//                       size: 100,
//                       color: Colors.white,
//                     ),
//                     const SizedBox(height: 20),
//                     // login Card
//                     Card(
//                       elevation: 10,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(15),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(20.0),
//                         child: Column(
//                           children: [
//                             const Text(
//                               "login to your account",
//                               style: TextStyle(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.teal,
//                               ),
//                             ),
//                             const SizedBox(height: 20),
//                             // Username Field
//                             TextFormField(
//                               controller: usernameController,
//                               decoration: const InputDecoration(
//                                 prefixIcon: Icon(Icons.person),
//                                 labelText: "Username",
//                                 border: OutlineInputBorder(),
//                               ),
//                             ),
//                             const SizedBox(height: 15),
//                             // Password Field
//                             TextFormField(
//                               controller: passwordController,
//                               obscureText: true,
//                               decoration: const InputDecoration(
//                                 prefixIcon: Icon(Icons.lock),
//                                 labelText: "Password",
//                                 border: OutlineInputBorder(),
//                               ),
//                             ),
//                             const SizedBox(height: 20),
//                             // login Button
//                             ElevatedButton(
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.teal,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 50,
//                                   vertical: 15,
//                                 ),
//                               ),
//                               onPressed: () async {
//                                 senddata();
//                               },
//                               child: const Text(
//                                 "login",
//                                 style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 16),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     // Register as Text
//                     const Text(
//                       "Or Register as:",
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     // Jobseeker and Jobprovider Buttons
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         TextButton(
//                           onPressed: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (context) => JobseekerRegistration()),
//                             );
//                           },
//                           child: const Text(
//                             "Jobseeker",
//                             style: TextStyle(
//                               color: Colors.black,
//                               fontSize: 16,
//                               decoration: TextDecoration.underline,
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 20),
//                         TextButton(
//                           onPressed: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (context) => JobproviderRegistration()),
//                             );
//                           },
//                           child: const Text(
//                             "Jobprovider",
//                             style: TextStyle(
//                               color: Colors.black,
//                               fontSize: 16,
//                               decoration: TextDecoration.underline,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 20),
//                     // Forgot Password Button
//                     TextButton(
//                       onPressed: () {
//                         // Add your forgot password logic here
//                         Navigator.push(context, MaterialPageRoute(builder: (context) => ForgotPasswordScreen()));
//                       },
//                       child: const Text(
//                         "Forgot Password?",
//                         style: TextStyle(
//                           color: Colors.black,
//                           fontSize: 16,
//                           decoration: TextDecoration.underline,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   void senddata() async {
//     String username = usernameController.text;
//     String password = passwordController.text;
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     final urls = Uri.parse(url + "/android_login");
//
//     try {
//       final response = await http.post(urls, body: {
//         'username': username,
//         'psw': password,
//       });
//
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           Fluttertoast.showToast(msg: 'Success');
//           String type = jsonDecode(response.body)['type'];
//           String lid = jsonDecode(response.body)['lid'].toString();
//           sh.setString("lid", lid);
//
//           // Navigate based on user type
//           if (type == 'user') {
//             Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage(),));
//             // Navigate to user home page if the user type is 'user'
//           } else if (type == 'jobprovider') {
//             sh.setString("jid", jsonDecode(response.body)['jid'].toString());
//             sh.setString("img", url+jsonDecode(response.body)['jid'].toString());
//             // Navigate to user home page if the user type is 'user'
//             Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage(),));
//           }
//           else if (type == 'jobseeker') {
//             sh.setString("sid", jsonDecode(response.body)['sid'].toString());
//             sh.setString("img", url+jsonDecode(response.body)['sid'].toString());
//             // Navigate to user home page if the user type is 'user'
//             Navigator.push(context, MaterialPageRoute(builder: (context) => SeekerHomeone(),));
//           }
//         } else {
//           Fluttertoast.showToast(msg: 'Invalid username or password');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     } finally {
//       setState(() {});
//     }
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:parttime/seeker/location.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'forgotpassword.dart';
import 'seeker/Registration.dart';
import 'provider/providerregistration.dart';
import 'seeker/HomeSeeker.dart';
import 'homedemo.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}



void _showJobSeekerInfoDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20), // Curved edges
        ),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Title
              const Text(
                "Welcome to GigHope!",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.orange, // Orange theme
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              // Content
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _InfoBullet(text: "Find short-term and long-term jobs on GigHope."),
                  _InfoBullet(text: "You can demand your salary when requesting a short-term job."),
                  _InfoBullet(text: "Your rating is determined by AI based on past feedback from job providers."),
                  _InfoBullet(text: "Wallet: Jobs are only accepted if your wallet has a minimum balance of ₹100."),
                  _InfoBullet(text: "The ₹100 is a cautionary fund to ensure job participation. Once the job is completed, it is refunded."),
                  _InfoBullet(text: "You can request long-term jobs and view assigned interview details."),
                  _InfoBullet(text: "Thank you for being a part of GigHope!"),
                ],
              ),

              const SizedBox(height: 20),

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context); // Close the dialog
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.orange, // Orange text
                    ),
                    child: const Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // Close dialog first
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const JobseekerRegistration(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange, // Orange button
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text("OK"),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

// Custom bullet point widget for better styling
class _InfoBullet extends StatelessWidget {
  final String text;
  const _InfoBullet({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.circle, size: 8, color: Colors.orange), // Small bullet icon
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}




void _showJobProviderInfoDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20), // Curved edges
        ),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Title
              const Text(
                "Job Provider Registration",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.orange, // Orange theme
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              // Content
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _InfoBullet(text: "When you register as a job provider, your account requires admin approval and cross-verification."),
                  _InfoBullet(text: "Once approved, you can log in using your username and password."),
                  _InfoBullet(text: "Our AI system helps in rating job seekers based on past work performance."),
                  _InfoBullet(text: "You can post both Short-Term and Long-Term job vacancies for job seekers."),
                ],
              ),

              const SizedBox(height: 20),

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context); // Close the dialog
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.orange, // Orange text
                    ),
                    child: const Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // Close dialog first
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const JobproviderRegistration(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange, // Orange button
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text("OK"),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

// Custom bullet point widget for better styling




// Custom bullet point widget for better styling



class _loginState extends State<login> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "GIGHOPE!",
                      style: TextStyle(
                        fontSize: 45,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Card(
                      elevation: 10,
                      color: Colors.white, // Card back to white
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          children: [
                            const Text(
                              "Login Now",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 20),
                            TextFormField(
                              controller: usernameController,
                              decoration: const InputDecoration(
                                prefixIcon: Icon(Icons.person),
                                labelText: "Username",
                                border: OutlineInputBorder(),
                              ),
                            ),
                            const SizedBox(height: 15),
                            TextFormField(
                              controller: passwordController,
                              obscureText: true,
                              decoration: const InputDecoration(
                                prefixIcon: Icon(Icons.lock),
                                labelText: "Password",
                                border: OutlineInputBorder(),
                              ),
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange[400],
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 50,
                                  vertical: 15,
                                ),
                              ),
                              onPressed: () async {
                                senddata();
                              },
                              child: const Text(
                                "Login",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16),
                              ),
                            ),
                            const SizedBox(height: 15),
                            TextButton(
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => ForgotPasswordScreen()));
                              },
                              child: const Text(
                                "Forgot Password?",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "New? Register Now",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(
                          onPressed: () => _showJobSeekerInfoDialog(context),
                          child: const Text(
                            "Jobseeker",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        TextButton(
                          onPressed: () => _showJobProviderInfoDialog(context),
                          child: const Text(
                            "Jobprovider",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),

                  ],

                ),

              ),
            ),
          ),
        ),
      ),
    );
  }

  void senddata() async {
    String username = usernameController.text;
    String password = passwordController.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    final urls = Uri.parse("$url/android_login");

    try {
      final response = await http.post(urls, body: {
        'username': username,
        'psw': password,
      });
      print(response);
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Success');
          String type = jsonDecode(response.body)['type'];
          String lid = jsonDecode(response.body)['lid'].toString();
          sh.setString("lid", lid);

          if (type == 'user') {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
          } else if (type == 'jobprovider') {
            sh.setString("jid", jsonDecode(response.body)['jid'].toString());
            sh.setString("img", "$url${jsonDecode(response.body)['jid']}");
            Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
          } else if (type == 'jobseeker') {
            sh.setString("sid", jsonDecode(response.body)['sid'].toString());
            sh.setString("img", "$url${jsonDecode(response.body)['sid']}");
            Navigator.push(context, MaterialPageRoute(builder: (context) => const sapp()));
            Navigator.push(context, MaterialPageRoute(builder: (context) => const SeekerHomeone()));
          }
        } else {
          Fluttertoast.showToast(msg: 'Invalid username or password');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }
}




