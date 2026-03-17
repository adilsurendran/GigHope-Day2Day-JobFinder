
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class JobproviderRegistration extends StatefulWidget {
  const JobproviderRegistration({Key? key}) : super(key: key);

  @override
  _JobproviderRegistrationState createState() => _JobproviderRegistrationState();
}

class _JobproviderRegistrationState extends State<JobproviderRegistration> {
  final TextEditingController fnameController = TextEditingController();
  final TextEditingController lnameController = TextEditingController();
  final TextEditingController placeController = TextEditingController();
  final TextEditingController pinController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  // final TextEditingController latitudeController = TextEditingController();
  // final TextEditingController longitudeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  File? licenseImage; // To store the selected image
  final ImagePicker _picker = ImagePicker();

  File? logoImage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("GIGIFYY!"),
        backgroundColor: Colors.orange[400],
      ),
      body: WillPopScope(
        onWillPop: () async {
          // Add your custom back button behavior here if needed
          return true; // Allow back navigation
        },
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Text(
                        "Register as Job Provider",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Company Details",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    _buildTextField(
                      controller: fnameController,
                      hintText: "Company Name",
                      icon: Icons.business,
                      validator: (value) {
                        if (value!.isEmpty) return 'Enter company name';
                        if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) return 'Only alphabets allowed';
                        return null;
                      },
                    ),
                    _buildTextField(
                      controller: lnameController,
                      hintText: "PIN",
                      icon: Icons.pin,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value!.isEmpty) return 'Enter your PIN';
                        if (!RegExp(r'^\d{6}$').hasMatch(value)) return 'PIN must be exactly 6 digits';
                        return null;
                      },
                    ),
                    _buildTextField(
                      controller: placeController,
                      hintText: "Place",
                      icon: Icons.location_on,
                      validator: (value) {
                        if (value!.isEmpty) return 'Enter your place';
                        if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) return 'Only alphabets allowed';
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

// Section: Contact Details
                    const Text(
                      "Contact Details",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    _buildTextField(
                      controller: phoneController,
                      hintText: "Phone Number",
                      icon: Icons.phone,
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value!.isEmpty) return 'Enter phone number';
                        if (!RegExp(r'^\d{1,13}$').hasMatch(value)) return 'Only numbers allowed (Max 13 digits)';
                        return null;
                      },
                    ),
                    _buildTextField(
                      controller: emailController,
                      hintText: "Email",
                      icon: Icons.email,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value!.isEmpty) return 'Enter an email';
                        if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) {
                          return 'Enter a valid email';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

// Section: Account Details
                    const Text(
                      "Account Details",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    _buildTextField(
                      controller: usernameController,
                      hintText: "Username As Email",
                      icon: Icons.person,
                      validator: (value) {
                        if (value!.isEmpty) return 'Enter a username as Email';
                        if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) {
                          return 'Enter a valid email';
                        }
                        return null;
                      },
                    ),
                    _buildTextField(
                      controller: passwordController,
                      hintText: "Password",
                      icon: Icons.lock,
                      obscureText: true,
                      validator: (value) {
                        if (value!.isEmpty) return 'Enter your password';
                        if (value.length < 8) return 'Password must be at least 8 characters';
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // Section: Company Details
                    // const Text(
                    //   "Company Details",
                    //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    // ),
                    // const SizedBox(height: 10),
                    // _buildTextField(
                    //   controller: fnameController,
                    //   hintText: "Company Name",
                    //   icon: Icons.business,
                    //   validator: (value) => value!.isEmpty ? 'Enter company name' : null,
                    // ),
                    // _buildTextField(
                    //   controller: lnameController,
                    //   hintText: "PIN",
                    //   icon: Icons.pin,
                    //   validator: (value) => value!.isEmpty ? 'Enter your PIN' : null,
                    // ),
                    // _buildTextField(
                    //   controller: placeController,
                    //   hintText: "Place",
                    //   icon: Icons.location_on,
                    //   validator: (value) => value!.isEmpty ? 'Enter your place' : null,
                    // ),
                    //
                    // const SizedBox(height: 20),
                    //
                    // // Section: Contact Details
                    // const Text(
                    //   "Contact Details",
                    //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    // ),
                    // const SizedBox(height: 10),
                    // _buildTextField(
                    //   controller: phoneController,
                    //   hintText: "Phone Number",
                    //   icon: Icons.phone,
                    //   keyboardType: TextInputType.phone,
                    //   validator: (value) => _validatePhone(value),
                    // ),
                    // _buildTextField(
                    //   controller: emailController,
                    //   hintText: "Email",
                    //   icon: Icons.email,
                    //   keyboardType: TextInputType.emailAddress,
                    //   validator: (value) => _validateEmail(value),
                    // ),
                    //
                    // const SizedBox(height: 20),
                    //
                    // // Section: Account Details
                    // const Text(
                    //   "Account Details",
                    //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    // ),
                    // const SizedBox(height: 10),
                    // _buildTextField(
                    //   controller: usernameController,
                    //   hintText: "Username As Email",
                    //   icon: Icons.person,
                    //   validator: (value) => value!.isEmpty ? 'Enter a username as Email' : null,
                    // ),
                    // _buildTextField(
                    //   controller: passwordController,
                    //   hintText: "Password",
                    //   icon: Icons.lock,
                    //   obscureText: true,
                    //   validator: (value) => value!.isEmpty ? 'Enter your password' : null,
                    // ),
                    //
                    // const SizedBox(height: 20),

                    // Section: License Upload
                    const Text(
                      "License Upload",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap:() => _pickImage("l"),
                      child: Container(
                        height: 150,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: licenseImage != null
                            ? Image.file(licenseImage!, fit: BoxFit.cover)
                            : const Center(
                          child: Icon(Icons.add_a_photo, size: 50, color: Colors.grey),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Section: Logo Upload
                    const Text(
                      "Logo Upload",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap:() => _pickImage("lg"),
                      child: Container(
                        height: 150,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: logoImage != null
                            ? Image.file(logoImage!, fit: BoxFit.cover)
                            : const Center(
                          child: Icon(Icons.add_a_photo, size: 50, color: Colors.grey),
                        ),
                      ),
                    ),


                    // const Text(
                    //   "Location",
                    //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    // ),
                    // const SizedBox(height: 10),
                    //
                    // _buildTextField(
                    //   controller: latitudeController,
                    //   hintText: "Latitude",
                    //   icon: Icons.location_on_rounded,
                    //   validator: (value) => value!.isEmpty ? 'Need this field' : null,
                    // ),
                    //
                    // _buildTextField(
                    //   controller: longitudeController,
                    //   hintText: "Longitude",
                    //   icon: Icons.location_on_rounded,
                    //   validator: (value) => value!.isEmpty ? 'Need this field' : null,
                    // ),



                    const SizedBox(height: 20),

                    // Register Button
                    Center(
                      child: ElevatedButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            if (licenseImage == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Please upload a license image")),
                              );
                            } else if (logoImage == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Please upload a logo image")),
                              );
                            } else {
                              _registerUser();
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange[400],
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          textStyle: const TextStyle(fontSize: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        child: const Text(
                          'Register Now',
                          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                      ),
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
          hintText: hintText,
          filled: true,
          fillColor: Colors.white,
        ),
        validator: validator,
      ),
    );
  }

  Future<void> _pickImage(String image) async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (image == "l" && pickedFile != null) {
      setState(() {
        licenseImage = File(pickedFile.path);
      });
    } else if (image == "lg" && pickedFile != null) {
      setState(() {
        logoImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _registerUser() async {
    final sh = await SharedPreferences.getInstance();
    String fname = fnameController.text.trim();
    String lname = lnameController.text.trim();
    String place = placeController.text.trim();
    String phone = phoneController.text.trim();
    String email = emailController.text.trim();
    String uname = usernameController.text.trim();
    String password = passwordController.text.trim();
    // String latitude = latitudeController.text.trim();
    // String longitude = longitudeController.text.trim();

    String url = sh.getString("url") ?? '';
    var request = http.MultipartRequest('POST', Uri.parse("$url/JobproviderRegistrationcode"));
    request.fields['name'] = fname;
    request.fields['pin'] = lname;
    request.fields['place'] = place;
    request.fields['phone'] = phone;
    request.fields['email'] = email;
    request.fields['uname'] = uname;
    request.fields['password'] = password;
    // request.fields['lattitude'] = latitude;
    // request.fields['longitude'] = longitude;

    if (licenseImage != null) {
      request.files.add(await http.MultipartFile.fromPath('license', licenseImage!.path));
    }
    if (logoImage != null) {
      request.files.add(await http.MultipartFile.fromPath('logo', logoImage!.path));
    }

    var response = await request.send();
    if (response.statusCode == 200) {
      var responseData = await response.stream.bytesToString();
      var jsonResponse = json.decode(responseData);
      if (jsonResponse['task'] == "ok") {

        String pid=jsonResponse["pid"].toString();
        final pref = await SharedPreferences.getInstance();
        String ip = pref.getString("url").toString();


        // String url = ip + "/job_history_all";

        String url = "$ip/mstart?pid=$pid"; // Append pid as a query parameter

        // if (await canLaunchUrl(Uri.parse(url))) {
          await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
        // } else {
        //   throw "Could not launch $url";
        // }
      




        // Navigator.push(context, MaterialPageRoute(builder: (context) => login()));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Error: Registration failed")),
        );
      }
    }
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter phone number';
    }
    String pattern = r'^[0-9]{10}$';
    RegExp regExp = RegExp(pattern);
    if (!regExp.hasMatch(value)) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter email address';
    }
    String pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    RegExp regExp = RegExp(pattern);
    if (!regExp.hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }
}
