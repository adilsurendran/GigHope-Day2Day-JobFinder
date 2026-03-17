import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'demologin.dart';

// import 'login.dart';




class ipset extends StatefulWidget {
  const ipset({super.key});

  @override
  State<ipset> createState() => _ipsetstate();
}

class _ipsetstate extends State<ipset> {
  final TextEditingController ipController = TextEditingController();
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Set IP", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    backgroundColor: Colors.orange  ,
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(5),
                child: TextField(

                  controller: ipController,
                  decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "IP Address with Port",
                      hintText: "eg. 192.168.1.89:5000"),


                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: ElevatedButton(
                  onPressed: () async{

                    String ip=ipController.text.toString();
                    final sh = await SharedPreferences.getInstance();
                    sh.setString("url", "http://$ip");
                    sh.setString("imgurl2", "http://$ip");
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const login()));
                  },

                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all<Color>(
                      Colors.orange, // Use a proper color value (e.g., Hex or RGB)
                    ),
                  ),
                  child: const Icon(Icons.key),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}