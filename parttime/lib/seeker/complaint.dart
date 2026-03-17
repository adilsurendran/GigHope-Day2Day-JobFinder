// // import 'dart:convert';
// //
// //
// // import 'package:flutter/material.dart';
// // import 'dart:io';
// //
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:http/http.dart' as http;
// //
// // import 'demologin.dart';
// //
// // class JobproviderRegistration extends StatefulWidget {
// //   const JobproviderRegistration({Key? key}) : super(key: key);
// //
// //   @override
// //   _JobproviderRegistrationState createState() => _JobproviderRegistrationState();
// // }
// //
// // class _JobproviderRegistrationState extends State<JobproviderRegistration> {
// //   TextEditingController dateInputController = TextEditingController();
// //   final TextEditingController fnameController = TextEditingController();
// //   final TextEditingController lnameController = TextEditingController();
// //   final TextEditingController placeController = TextEditingController();
// //   final TextEditingController postController = TextEditingController();
// //   final TextEditingController pinController = TextEditingController();
// //   final TextEditingController phoneController = TextEditingController();
// //   final TextEditingController emailController = TextEditingController();
// //   final TextEditingController usernameController = TextEditingController();
// //   final TextEditingController passwordController = TextEditingController();
// //   String? selectedGender;
// //   final _formKey = GlobalKey<FormState>(); // Add a global key for the form
// //
// //
// //
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //         backgroundColor: Colors.white,
// //         appBar: AppBar(
// //           title: const Text("Partime job"),
// //         ),
// //         body: SafeArea(
// //             child:Form(
// //                 key: _formKey, child: SingleChildScrollView(
// //                 child: Column(children: [
// //                   const Padding(
// //                     padding: EdgeInsets.all(8.0),
// //                     child: Align(
// //                       alignment: Alignment.center,
// //                       child: Text(
// //                         "Register",
// //                         style: TextStyle(
// //                           fontSize: 25,
// //                           fontWeight: FontWeight.bold,
// //                           color: Colors.blue,
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //
// //                   Padding(
// //                     padding: EdgeInsets.all(8.0),
// //                     child: TextFormField(
// //                       controller: fnameController,
// //                       decoration: InputDecoration(
// //                         fillColor: Colors.white,
// //                         border: OutlineInputBorder(),
// //                         hintText: "Company name",
// //                       ),
// //                       validator: (value) {
// //                         if (value!.isEmpty) {
// //                           return 'Please enter your Company name';
// //                         }
// //                         return null; // Return null if the input is valid
// //                       },
// //                     ),
// //                   ),
// //                   Padding(
// //                     padding: EdgeInsets.all(8.0),
// //                     child: TextFormField(
// //                       controller: lnameController,
// //                       decoration: InputDecoration(
// //                         fillColor: Colors.white,
// //                         border: OutlineInputBorder(),
// //                         hintText: "Pin",
// //                       ),
// //                       validator: (value) {
// //                         if (value!.isEmpty) {
// //                           return 'Please enter pin';
// //                         }
// //                         return null; // Return null if the input is valid
// //                       },
// //                     ),
// //                   ),
// //                   Padding(
// //                     padding: EdgeInsets.all(8.0),
// //                     child: TextFormField(
// //                       controller: placeController,
// //                       decoration: InputDecoration(
// //                         fillColor: Colors.white,
// //                         border: OutlineInputBorder(),
// //                         hintText: "place",
// //                       ),
// //                       validator: (value) {
// //                         if (value!.isEmpty) {
// //                           return 'Please enter your place';
// //                         }
// //                         return null; // Return null if the input is valid
// //                       },
// //                     ),
// //                   ),
// //                   Padding(
// //                     padding: EdgeInsets.all(8.0),
// //                     child: TextFormField(
// //                       controller: postController,
// //                       decoration: InputDecoration(
// //                         fillColor: Colors.white,
// //                         border: OutlineInputBorder(),
// //                         hintText: "License",
// //                       ),
// //                       validator: (value) {
// //                         if (value!.isEmpty) {
// //                           return 'Please upload license';
// //                         }
// //                         return null; // Return null if the input is valid
// //                       },
// //                     ),
// //                   ),
// //
// //                   Padding(
// //                     padding: EdgeInsets.all(8.0),
// //                     child: TextFormField(
// //                       controller: phoneController,
// //                       decoration: InputDecoration(
// //                         fillColor: Colors.white,
// //                         border: OutlineInputBorder(),
// //                         hintText: "Phone",
// //                       ),
// //                     ),
// //                   ),
// //                   Padding(
// //                       padding: EdgeInsets.all(8.0),
// //                       child: TextFormField(
// //                           controller: emailController,
// //                           decoration: InputDecoration(
// //                             fillColor: Colors.white,
// //                             border: OutlineInputBorder(),
// //                             hintText: "Email",
// //                           ))),
// //
// //                   Padding(
// //                       padding: EdgeInsets.all(8.0),
// //                       child: TextFormField(
// //                         controller: usernameController,
// //                         decoration: InputDecoration(
// //                           fillColor: Colors.white,
// //                           border: OutlineInputBorder(),
// //                           hintText: "Username",
// //                         ),
// //                         validator: (value) {
// //                           if (value!.isEmpty) {
// //                             return 'Please enter your username';
// //                           }
// //                           return null; // Return null if the input is valid
// //                         },
// //                       )),
// //                   Padding(
// //                       padding: EdgeInsets.all(8.0),
// //                       child: TextFormField(
// //                         controller: usernameController,
// //                         decoration: InputDecoration(
// //                           fillColor: Colors.white,
// //                           border: OutlineInputBorder(),
// //                           hintText: "Password",
// //                         ),
// //                         validator: (value) {
// //                           if (value!.isEmpty) {
// //                             return 'Please enter your password';
// //                           }
// //                           return null; // Return null if the input is valid
// //                         },
// //                       )),
// //                   Padding(
// //                     padding: EdgeInsets.all(8.0),
// //                     child: ElevatedButton.icon(
// //                       onPressed: () async {
// //                         if(!_formKey.currentState!.validate())
// //                         {print("vvvvvvvvvvvvvvvvvvv");}
// //                         else{
// //                           final sh = await SharedPreferences.getInstance();
// //                           String fname=fnameController.text.toString();
// //                           String lname=lnameController.text.toString();
// //                           String place=placeController.text.toString();
// //                           String post=postController.text.toString();
// //                           String pin=pinController.text.toString();
// //                           String phone=phoneController.text.toString();
// //                           String email=emailController.text.toString();
// //                           String uname=usernameController.text.toString();
// //                           String pasword=passwordController.text.toString();
// //
// //
// //                           String url = sh.getString("url").toString();
// //                           print("okkkkkkkkkkkkkkkkk");
// //                           var data = await http.post(
// //                               Uri.parse(url+"JobproviderRegistrationcode"),
// //                               body: {'fname':fname,
// //                                 'lname':lname,
// //                                 'place':place,
// //                                 'post':post,
// //                                 'pin':pin,
// //                                 'phone':phone,
// //                                 'email':email,
// //                                 'uname':uname,
// //                                 'password':pasword,
// //                                 'lid':sh.getString("lid").toString(),
// //                               });
// //                           var jasondata = json.decode(data.body);
// //                           String status=jasondata['task'].toString();
// //                           if(status=="valid")
// //                           {
// //
// //                             Navigator.push(context,
// //                                 MaterialPageRoute(builder: (context) => login()));
// //
// //                           }
// //                           else{
// //                             print("error");
// //
// //                           }}
// //
// //                       },
// //                       icon: Icon(Icons.send),
// //                       label: Text('Register now'),
// //                       style: ButtonStyle(
// //                         backgroundColor: MaterialStateProperty.all<Color>(
// //                           Color(0xFF6ADC50), // Use a proper color value (e.g., Hex or RGB)
// //                         ),
// //                       ),
// //                     ),
// //                   )])))
// //         ));
// //   }
// // }
//
//
// import 'dart:convert';
// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import '../demologin.dart';
//
// class JobproviderRegistration extends StatefulWidget {
//   const JobproviderRegistration({Key? key}) : super(key: key);
//
//   @override
//   _JobproviderRegistrationState createState() => _JobproviderRegistrationState();
// }
//
// class _JobproviderRegistrationState extends State<JobproviderRegistration> {
//   final TextEditingController fnameController = TextEditingController();
//   final TextEditingController lnameController = TextEditingController();
//   final TextEditingController placeController = TextEditingController();
//   final TextEditingController pinController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController usernameController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final _formKey = GlobalKey<FormState>();
//
//   File? licenseImage; // To store the selected image
//   final ImagePicker _picker = ImagePicker();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         title: const Text("Job Provider Registration"),
//         backgroundColor: Colors.teal,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Center(
//                     child: Text(
//                       "Register as Job Provider",
//                       style: TextStyle(
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//
//                   // Section: Company Details
//                   const Text(
//                     "Company Details",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 10),
//                   _buildTextField(
//                     controller: fnameController,
//                     hintText: "Company Name",
//                     icon: Icons.business,
//                     validator: (value) => value!.isEmpty ? 'Enter company name' : null,
//                   ),
//                   _buildTextField(
//                     controller: lnameController,
//                     hintText: "PIN",
//                     icon: Icons.pin,
//                     validator: (value) => value!.isEmpty ? 'Enter your PIN' : null,
//                   ),
//                   _buildTextField(
//                     controller: placeController,
//                     hintText: "Place",
//                     icon: Icons.location_on,
//                     validator: (value) => value!.isEmpty ? 'Enter your place' : null,
//                   ),
//
//                   const SizedBox(height: 20),
//
//                   // Section: License Upload
//                   const Text(
//                     "License Upload",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 10),
//                   GestureDetector(
//                     onTap: _pickImage,
//                     child: Container(
//                       height: 150,
//                       decoration: BoxDecoration(
//                         color: Colors.grey[200],
//                         borderRadius: BorderRadius.circular(8),
//                         border: Border.all(color: Colors.grey),
//                       ),
//                       child: licenseImage != null
//                           ? Image.file(licenseImage!, fit: BoxFit.cover)
//                           : const Center(
//                         child: Icon(Icons.add_a_photo, size: 50, color: Colors.grey),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//
//                   // Section: Contact Details
//                   const Text(
//                     "Contact Details",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 10),
//                   _buildTextField(
//                     controller: phoneController,
//                     hintText: "Phone Number",
//                     icon: Icons.phone,
//                     keyboardType: TextInputType.phone,
//                   ),
//                   _buildTextField(
//                     controller: emailController,
//                     hintText: "Email",
//                     icon: Icons.email,
//                     keyboardType: TextInputType.emailAddress,
//                   ),
//
//                   const SizedBox(height: 20),
//
//                   // Section: Account Details
//                   const Text(
//                     "Account Details",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 10),
//                   _buildTextField(
//                     controller: usernameController,
//                     hintText: "Username",
//                     icon: Icons.person,
//                     validator: (value) => value!.isEmpty ? 'Enter a username' : null,
//                   ),
//                   _buildTextField(
//                     controller: passwordController,
//                     hintText: "Password",
//                     icon: Icons.lock,
//                     obscureText: true,
//                     validator: (value) => value!.isEmpty ? 'Enter your password' : null,
//                   ),
//
//                   const SizedBox(height: 20),
//
//                   // Register Button
//                   Center(
//                     child: ElevatedButton.icon(
//                       onPressed: () async {
//                         if (_formKey.currentState!.validate()) {
//                           if (licenseImage == null) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text("Please upload a license image")),
//                             );
//                           } else {
//                             _registerUser();
//                           }
//                         }
//                       },
//                       icon: const Icon(Icons.send),
//                       label: const Text('Register Now'),
//                       style: ElevatedButton.styleFrom(
//                         primary: Colors.teal,
//                         padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                         textStyle: const TextStyle(fontSize: 16),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String hintText,
//     IconData? icon,
//     TextInputType keyboardType = TextInputType.text,
//     bool obscureText = false,
//     String? Function(String?)? validator,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 16.0),
//       child: TextFormField(
//         controller: controller,
//         obscureText: obscureText,
//         keyboardType: keyboardType,
//         decoration: InputDecoration(
//           prefixIcon: Icon(icon),
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
//           hintText: hintText,
//           filled: true,
//           fillColor: Colors.white,
//         ),
//         validator: validator,
//       ),
//     );
//   }
//
//   Future<void> _pickImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         licenseImage = File(pickedFile.path);
//       });
//     }
//   }
//
//   Future<void> _registerUser() async {
//     final sh = await SharedPreferences.getInstance();
//     String fname = fnameController.text.trim();
//     String lname = lnameController.text.trim();
//     String place = placeController.text.trim();
//     String pin = pinController.text.trim();
//     String phone = phoneController.text.trim();
//     String email = emailController.text.trim();
//     String uname = usernameController.text.trim();
//     String password = passwordController.text.trim();
//
//     String url = sh.getString("url") ?? '';
//     var request = http.MultipartRequest('POST', Uri.parse(url + "/JobproviderRegistrationcode"));
//     request.fields['name'] = fname;
//     request.fields['pin'] = lname;
//     request.fields['place'] = place;
//
//     request.fields['phone'] = phone;
//     request.fields['email'] = email;
//     request.fields['uname'] = uname;
//     request.fields['password'] = password;
//
//
//     if (licenseImage != null) {
//       request.files.add(await http.MultipartFile.fromPath('license', licenseImage!.path));
//     }
//
//     var response = await request.send();
//     if (response.statusCode == 200) {
//       var responseData = await response.stream.bytesToString();
//       var jsonResponse = json.decode(responseData);
//       if (jsonResponse['task'] == "ok") {
//         Navigator.push(context, MaterialPageRoute(builder: (context) => login()));
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Error: Registration failed")),
//         );
//       }
//     }
//   }
// }
