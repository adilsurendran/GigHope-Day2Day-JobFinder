

import 'package:flutter/material.dart';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';



import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

import 'homedemo.dart';





void main() {
  runApp(const jobprovider_profile2());
}

class jobprovider_profile2 extends StatelessWidget {
  const jobprovider_profile2({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // home:  (title: 'Sent Complaint'),
    );
  }
}


class userProfile_new1 extends StatefulWidget {
  const userProfile_new1({super.key, required this.title});


  final String title;

  @override
  State<userProfile_new1> createState() => _userProfile_new1State();
}
class _userProfile_new1State extends State<userProfile_new1> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    senddata();
  }

  _userProfile_new1State()
;


  String name='name';
  String phone='phone';
  String email='email';
  String place='place';
  String photo='photo';
  String pin='pin';





  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async{
        Navigator.push(context, MaterialPageRoute(builder: (context) =>const HomePage (),));

        return false;

      },
      child: Scaffold(
        backgroundColor: Colors.grey.shade300,
        body: SingleChildScrollView(
          child: Stack(
            children: [
              SizedBox(
                height: 280,
                width: double.infinity,
                child: Image.network(
                  photo,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(16.0, 240.0, 16.0, 16.0),
                child: InkWell(
                  onTap: (){
                    showDialog(context: context, builder: (context) => Image.network(photo),);
                  },
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16.0),
                            margin: const EdgeInsets.only(top: 16.0),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20.0)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                    margin: const EdgeInsets.only(left: 110.0),
                                    child: Row(
                                      // mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                          MainAxisAlignment.start,
                                          children: [
                                            Text(
                                              name,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleLarge,
                                            ),
                                            // Text(
                                            //   '$email',
                                            //   style: Theme.of(context)
                                            //       .textTheme
                                            //       .bodyText1,
                                            // ),
                                            const SizedBox(
                                              height: 40,
                                            )
                                          ],
                                        ),
                                        const Spacer(),
                                        CircleAvatar(
                                          backgroundColor: Colors.blueAccent,
                                          child: IconButton(
                                              onPressed: () {
                                                // Navigator.push(context, MaterialPageRoute(builder: (context) => edit_profile(title: '',),));
                                              },
                                              icon: const Icon(
                                                Icons.edit_outlined,
                                                color: Colors.white,
                                                size: 18,
                                              )
                                          ),
                                        )
                                      ],
                                    )),
                                // SizedBox(height: 10.0),
                                const Row(
                                  children: [

                                  ],
                                ),
                              ],
                            ),
                          ),
                          Container(
                            height: 90,
                            width: 90,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.0),
                                image:  DecorationImage(
                                    image: NetworkImage(
                                        photo),
                                    fit: BoxFit.cover)),
                            margin: const EdgeInsets.only(left: 20.0),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: Column(
                          children:  [
                            const ListTile(
                              title: Text("Profile Information",style: TextStyle(
                                fontWeight: FontWeight.bold,  // Make the text bold
                                fontSize: 18,  // You can also adjust the font size if needed
                              ),),
                            ),
                            const Divider(),

                            // ListTile(
                            //   title: Text('Adress'),
                            //   subtitle: Text( ' ${place} \n ${post}  \n ${district} '),
                            //   leading: Icon(Icons.location_city),
                            // ),




                            ListTile(
                              title: const Text('Email'),
                              subtitle: Text(email),
                              leading: const Icon(Icons.mail_outline),
                            ),
                            ListTile(
                              title: const Text("Phone"),
                              subtitle: Text(phone),
                              leading: const Icon(Icons.phone),
                            ),
                            ListTile(
                              title: const Text('Pin'),
                              subtitle: Text(pin),
                              leading: const Icon(Icons.pin_drop),
                            ),
                            ListTile(
                              title: const Text('Place'),
                              subtitle: Text(place),
                              leading: const Icon(Icons.place_outlined),
                            ),

                            // Divider(),
                            //
                            // ListTile(
                            //   title: Text("Contact",style: TextStyle(
                            //     fontWeight: FontWeight.bold,  // Make the text bold
                            //     fontSize: 18,  // You can also adjust the font size if needed
                            //   ),),
                            // ),
                            //
                            // Divider(),

                            // ListTile(
                            //   title: Text('Contact US'),
                            //   subtitle: Text(contactus),
                            //   leading: Icon(Icons.contact_support),
                            // ),
                            // ListTile(
                            //   title: Text('About US'),
                            //   subtitle: Text(aboutus),
                            //   leading: Icon(Icons.contact_emergency),
                            // ),











                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 60,
                left: 20,
                child: MaterialButton(
                  minWidth: 0.2,
                  elevation: 0.2,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  onPressed: () {

                    // Navigator.push(context, MaterialPageRoute(builder: (context) =>HomePage (),));



                  },
                  child: const Icon(Icons.arrow_back_ios_outlined,
                      color: Colors.indigo),
                ),
              ),

            ],

          ),

        ),

      ),
    );
  }





  void senddata()async{



    SharedPreferences sh=await SharedPreferences.getInstance();
    String url=sh.getString('url').toString();
    String lid=sh.getString('lid').toString();
    final urls=Uri.parse("$url/user_view_profile/");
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
            pin=jsonDecode(response.body)['pin'].toString();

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