//
//
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'demologin.dart';
//
// class ForgotPasswordScreen extends StatelessWidget {
//   // const ForgotPasswordScreen({Key? key}) : super(key: key);
//   final TextEditingController emailController = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('GIGIFYY!'),
//         backgroundColor: Colors.orange[400],
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//         actions: const [
//           Icon(Icons.more_vert),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//             const SizedBox(height: 80),
//         const Icon(
//           Icons.lock,
//           size: 80,
//           color: Colors.blue,
//         ),
//         const SizedBox(height: 20),
//         const Text(
//           'Forgot password',
//           style: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//           textAlign: TextAlign.center,
//         ),
//         const SizedBox(height: 20),
//         const Text(
//           'Provide your email and we will send you a link to view your password',
//           style: TextStyle(
//             fontSize: 16,
//           ),
//           textAlign: TextAlign.center,
//         ),
//         const SizedBox(height: 20),
//         TextField(
//           controller: emailController,
//           decoration: const InputDecoration(
//             hintText: 'Enter your email',
//             border: OutlineInputBorder(),
//           ),
//         ),
//         const SizedBox(height: 20),
//         ElevatedButton(
//
//             onPressed: () async {
//         // Handle password reset logic here
//
// String email=emailController.text.toString();
//
//               SharedPreferences sh = await SharedPreferences.getInstance();
//               String url = sh.getString('url').toString();
//               final urls = Uri.parse(url + "/forgot_password");
//
//               try {
//                 final response = await http.post(urls, body: {
//                   'email': email,
//
//                 });
//
//                 if (response.statusCode == 200) {
//                   String status = jsonDecode(response.body)['status'];
//                   if (status == 'valid') {
//                     Fluttertoast.showToast(msg: 'Success');
//                     Navigator.push(context, MaterialPageRoute(builder: (context) =>login (),));
//                   } else {
//                     Fluttertoast.showToast(msg: 'Network Error');
//                   }
//                 }
//               } catch (e) {
//                 Fluttertoast.showToast(msg: e.toString());
//               } finally {
//                 // setState(() {});
//               }
//       },
//         child: const Text('Send Request'),
//       ),
//       const SizedBox(height: 20),
//       TextButton(
//         onPressed: () {
//           Navigator.pop(context);
//         },
//         child: const Text('Back to Login'),
//       ),
//       ],
//     ),
//     ),
//     );
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'demologin.dart';

class ForgotPasswordScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();

  ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GIGIFYY!'),
        backgroundColor: Colors.orange[400],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 80),
              const Icon(
                Icons.lock,
                size: 80,
                color: Colors.orange,
              ),
              const SizedBox(height: 20),
              const Text(
                'Forgot password',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                'Provide your email and we will send you a link to view your password',
                style: TextStyle(
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: 'Enter your email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                  prefixIcon: const Icon(Icons.email, color: Colors.orange),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange[400],
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () async {
                  String email = emailController.text.toString();
                  SharedPreferences sh = await SharedPreferences.getInstance();
                  String url = sh.getString('url').toString();
                  final urls = Uri.parse('$url/forgot_password');

                  try {
                    final response = await http.post(urls, body: {'email': email});

                    if (response.statusCode == 200) {
                      String status = jsonDecode(response.body)['status'];
                      if (status == 'valid') {
                        Fluttertoast.showToast(msg: 'Success');
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const login()),
                        );
                      } else {
                        Fluttertoast.showToast(msg: 'Network Error');
                      }
                    }
                  } catch (e) {
                    Fluttertoast.showToast(msg: e.toString());
                  }
                },
                child: const Text(
                  'Send Request',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: TextButton.styleFrom(
                  foregroundColor: Colors.orange[400],
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                child: const Text('Back to Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
