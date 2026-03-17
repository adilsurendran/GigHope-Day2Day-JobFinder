// import 'dart:convert';
// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'demologin.dart';
//
// class JobseekerRegistration extends StatefulWidget {
//   const JobseekerRegistration({Key? key}) : super(key: key);
//
//   @override
//   _JobseekerRegistrationState createState() => _JobseekerRegistrationState();
// }
//
// class _JobseekerRegistrationState extends State<JobseekerRegistration> {
//   final TextEditingController fnameController = TextEditingController();
//   final TextEditingController lnameController = TextEditingController();
//   final TextEditingController placeController = TextEditingController();
//   final TextEditingController postController = TextEditingController();
//   final TextEditingController pinController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController usernameController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//
//   File? photoImage;
//   File? proofImage;
//   String? selectedQualification;
//   final _formKey = GlobalKey<FormState>();
//   final ImagePicker _picker = ImagePicker();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: const Text("Part-Time Job Registration"),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16.0),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Align(
//                   alignment: Alignment.center,
//                   child: Text(
//                     "Register as Job Seeker",
//                     style: TextStyle(
//                       fontSize: 25,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.blue,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//
//                 _buildTextField(controller: fnameController, hintText: "First Name"),
//                 _buildTextField(controller: lnameController, hintText: "Last Name"),
//                 _buildTextField(controller: placeController, hintText: "Place"),
//                 _buildTextField(controller: postController, hintText: "Age"),
//                 _buildTextField(controller: pinController, hintText: "Qualification"),
//                 _buildTextField(controller: phoneController, hintText: "Phone", keyboardType: TextInputType.phone),
//                 _buildTextField(controller: emailController, hintText: "Email", keyboardType: TextInputType.emailAddress),
//                 _buildTextField(controller: usernameController, hintText: "Experience"),
//                 _buildTextField(controller: passwordController, hintText: "Password", obscureText: true),
//
//                 const SizedBox(height: 20),
//
//                 // Qualification Radio Buttons
//                 const Text(
//                   "Qualification",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//                 ListTile(
//                   title: const Text("Upto 10th Class"),
//                   leading: Radio<String>(
//                     value: "Upto 10th",
//                     groupValue: selectedQualification,
//                     onChanged: (String? value) {
//                       setState(() {
//                         selectedQualification = value;
//                       });
//                     },
//                   ),
//                 ),
//                 ListTile(
//                   title: const Text("Upto Degree"),
//                   leading: Radio<String>(
//                     value: "Upto Degree",
//                     groupValue: selectedQualification,
//                     onChanged: (String? value) {
//                       setState(() {
//                         selectedQualification = value;
//                       });
//                     },
//                   ),
//                 ),
//                 ListTile(
//                   title: const Text("Degree or Above"),
//                   leading: Radio<String>(
//                     value: "Degree or Above",
//                     groupValue: selectedQualification,
//                     onChanged: (String? value) {
//                       setState(() {
//                         selectedQualification = value;
//                       });
//                     },
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 // Photo Upload Section
//                 const Text(
//                   "Upload Your Photo",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//                 GestureDetector(
//                   onTap: () => _pickImage('photo'),
//                   child: _buildImagePicker(photoImage),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 // Proof Upload Section
//                 const Text(
//                   "Upload Your Proof",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//                 GestureDetector(
//                   onTap: () => _pickImage('proof'),
//                   child: _buildImagePicker(proofImage),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 // Register Button
//                 Center(
//                   child: ElevatedButton.icon(
//                     onPressed: _register,
//                     icon: const Icon(Icons.send),
//                     label: const Text('Register Now'),
//                     style: ElevatedButton.styleFrom(
//                       primary: Colors.blueAccent,
//                       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                       textStyle: const TextStyle(fontSize: 16),
//                     ),
//                   ),
//                 ),
//               ],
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
//     TextInputType keyboardType = TextInputType.text,
//     bool obscureText = false,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: keyboardType,
//         obscureText: obscureText,
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: Colors.white,
//           hintText: hintText,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8.0),
//           ),
//         ),
//         validator: (value) {
//           if (value == null || value.isEmpty) {
//             return 'Please enter your $hintText';
//           }
//           return null;
//         },
//       ),
//     );
//   }
//
//   Widget _buildImagePicker(File? image) {
//     return Container(
//       height: 150,
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: Colors.grey),
//       ),
//       child: image == null
//           ? const Center(
//         child: Icon(Icons.add_a_photo, size: 50, color: Colors.grey),
//       )
//           : Image.file(image, fit: BoxFit.cover),
//     );
//   }
//
//   Future<void> _pickImage(String type) async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         if (type == 'photo') {
//           photoImage = File(pickedFile.path);
//         } else if (type == 'proof') {
//           proofImage = File(pickedFile.path);
//         }
//       });
//     }
//   }
//
//   Future<void> _register() async {
//     if (_formKey.currentState!.validate()) {
//       if (photoImage == null || proofImage == null) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Please upload your photo and proof")),
//         );
//         return;
//       }
//
//       final sh = await SharedPreferences.getInstance();
//       String fname = fnameController.text.trim();
//       String lname = lnameController.text.trim();
//       String place = placeController.text.trim();
//       String post = postController.text.trim();
//       String pin = pinController.text.trim();
//       String phone = phoneController.text.trim();
//       String email = emailController.text.trim();
//       String uname = usernameController.text.trim();
//       String password = passwordController.text.trim();
//       String qualification = selectedQualification ?? "";
//
//       String url = sh.getString("url") ?? '';
//       var request = http.MultipartRequest('POST', Uri.parse(url + "JobseekerRegistrationcode"));
//       request.fields['fname'] = fname;
//       request.fields['lname'] = lname;
//       request.fields['place'] = place;
//       request.fields['post'] = post;
//       request.fields['pin'] = pin;
//       request.fields['phone'] = phone;
//       request.fields['email'] = email;
//       request.fields['uname'] = uname;
//       request.fields['password'] = password;
//       request.fields['qualification'] = qualification;
//       request.fields['lid'] = sh.getString("lid") ?? '';
//
//       if (photoImage != null) {
//         request.files.add(await http.MultipartFile.fromPath('photo', photoImage!.path));
//       }
//
//       if (proofImage != null) {
//         request.files.add(await http.MultipartFile.fromPath('proof', proofImage!.path));
//       }
//
//       var response = await request.send();
//       if (response.statusCode == 200) {
//         var responseData = await response.stream.bytesToString();
//         var jsonResponse = json.decode(responseData);
//         if (jsonResponse['task'] == "valid") {
//           Navigator.push(context, MaterialPageRoute(builder: (context) => login()));
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("Registration failed")),
//           );
//         }
//       }
//     }
//   }
// }



import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../demologin.dart';

class JobseekerRegistration extends StatefulWidget {
  const JobseekerRegistration({Key? key}) : super(key: key);

  @override
  _JobseekerRegistrationState createState() => _JobseekerRegistrationState();
}

class _JobseekerRegistrationState extends State<JobseekerRegistration> {
  final TextEditingController nameController = TextEditingController();
  // final TextEditingController lnameController = TextEditingController();
  final TextEditingController placeController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController expController = TextEditingController();

  File? photoImage;
  File? proofImage;
  String? selectedQualification;
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("GIGIFYY!"),
        backgroundColor: Colors.orange[400],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Align(
                  alignment: Alignment.center,
                  child: Text(
                    "Register as Job Seeker",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Personal Details Section
                const Text(
                  "Personal Details",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    hintText: "Name",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    } else if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value)) {
                      return 'Only alphabets are allowed';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                // _buildTextField(controller: lnameController, hintText: "Last Name"),
                TextFormField(
                  controller: placeController,
                  decoration: const InputDecoration(
                    hintText: "Place",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a place';
                    } else if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value)) {
                      return 'Only alphabets are allowed';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // _buildTextField(controller: ageController, hintText: "Age"),
                // _buildTextField(controller: phoneController, hintText: "Phone", keyboardType: TextInputType.phone),
                // _buildTextField(controller: emailController, hintText: "Email", keyboardType: TextInputType.emailAddress),
                TextFormField(
                  controller: ageController,
                  decoration: const InputDecoration(
                    hintText: "Age",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.cake),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Enter your age';
                    if (!RegExp(r'^[1-9][0-9]?$|^99$').hasMatch(value)) return 'Age must be between 1 and 99';
                    return null;
                  },
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: phoneController,
                  decoration: const InputDecoration(
                    hintText: "Phone",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Enter phone number';
                    if (!RegExp(r'^\d{1,13}$').hasMatch(value)) return 'Only numbers allowed (Max 13 digits)';
                    return null;
                  },
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    hintText: "Email",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Enter an email';
                    if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),


                const SizedBox(height: 20),

                // Experience Section
                const Text(
                  "Experience",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                _buildTextField(controller: expController, hintText: "Experience"),

                const SizedBox(height: 20),

                // Qualification Radio Buttons
                const Text(
                  "Qualification",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                RadioListTile(value: "Upto 10", groupValue: selectedQualification, onChanged: (value) { setState(() {selectedQualification="Upto 10";}); },title: const Text("Upto 10"),),
                RadioListTile(value: "Upto Degree", groupValue: selectedQualification, onChanged: (value) { setState(() {selectedQualification="Upto Degree";}); },title: const Text("Upto Degree"),),
                RadioListTile(value: "Degree or above", groupValue: selectedQualification, onChanged: (value) { setState(() {selectedQualification="Degree or above";}); },title: const Text("Degree or above"),),
                const SizedBox(height: 20),

// Username Section (Added above Password)
                const Text(
                  "Username As Email",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: usernameController,
                  decoration: const InputDecoration(
                    hintText: "Username as email",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Enter a username as email';
                    if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

// Password Section
                const Text(
                  "Password",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: passwordController,
                  decoration: const InputDecoration(
                    hintText: "Password",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Enter your password';
                    if (value.length < 8) return 'Password must be at least 8 characters';
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // const SizedBox(height: 20),
                //
                // // Username Section (Added above Password)
                // const Text(
                //   "Username As Email",
                //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                // ),
                // const SizedBox(height: 10),
                // _buildTextField(controller: usernameController, hintText: "Username as email"),
                //
                // const SizedBox(height: 20),
                //
                // // Password Section
                // const Text(
                //   "Password",
                //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                // ),
                // const SizedBox(height: 10),
                // _buildTextField(controller: passwordController, hintText: "Password", obscureText: true),
                //
                // const SizedBox(height: 20),

                // Photo Upload Section
                const Text(
                  "Upload Your Photo",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onTap: () => _pickImage('photo'),
                  child: _buildImagePicker(photoImage),
                ),

                const SizedBox(height: 20),

                // Proof Upload Section
                const Text(
                  "Upload Your Proof",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onTap: () => _pickImage('proof'),
                  child: _buildImagePicker(proofImage),
                ),

                const SizedBox(height: 20),

                // Register Button
                Center(
                  child: ElevatedButton(
                    onPressed: _register,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange[400],
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 5,
                    ),
                    child: const Text(
                      'Register Now',
                      style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                  ),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          hintText: hintText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter your $hintText';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildImagePicker(File? image) {
    return Container(
      height: 150,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey),
      ),
      child: image == null
          ? const Center(
        child: Icon(Icons.add_a_photo, size: 50, color: Colors.grey),
      )
          : Image.file(image, fit: BoxFit.cover),
    );
  }

  Future<void> _pickImage(String type) async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        if (type == 'photo') {
          photoImage = File(pickedFile.path);
        } else if (type == 'proof') {
          proofImage = File(pickedFile.path);
        }
      });
    }
  }

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      if (photoImage == null || proofImage == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please upload your photo and proof")),
        );
        return;
      }

      final sh = await SharedPreferences.getInstance();
      String name = nameController.text.trim();
      // String lname = lnameController.text.trim();
      String place = placeController.text.trim();
      String age = ageController.text.trim();
      String phone = phoneController.text.trim();
      String email = emailController.text.trim();
      String exp = expController.text.trim();
      String uname = usernameController.text.trim();
      String password = passwordController.text.trim();
      String qualification = selectedQualification ?? "Not Provided";

      String url = sh.getString("url") ?? '';
      var request = http.MultipartRequest('POST', Uri.parse("$url/jobseerker_registration"));
      request.fields['name'] = name;
      // request.fields['lname'] = lname;
      request.fields['place'] = place;
      request.fields['age'] = age;
      request.fields['phone'] = phone;
      request.fields['email'] = email;
      request.fields['uname'] = uname;
      request.fields['passw'] = password;
      request.fields['experience'] = exp;
      request.fields['qualificataion'] = qualification;


      if (photoImage != null) {
        request.files.add(await http.MultipartFile.fromPath('photo', photoImage!.path));
      }

      if (proofImage != null) {
        request.files.add(await http.MultipartFile.fromPath('proof', proofImage!.path));
      }

      var response = await request.send();
      if (response.statusCode == 200) {
        var responseData = await response.stream.bytesToString();
        var jsonResponse = json.decode(responseData);
        if (jsonResponse['task'] == "valid") {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const login()));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Registration failed")),
          );
        }
      }
    }
  }
}
