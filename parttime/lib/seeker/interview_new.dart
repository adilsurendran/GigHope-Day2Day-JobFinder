// import 'dart:convert';
// import 'dart:math';
//
//
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// // import 'package:ksrtc/view%20stop.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
//
//
//
//
//
//
// class viewinterview extends StatelessWidget {
//   const viewinterview({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         // This is the theme of your application.
//         //
//         // Try running your application with "flutter run". You'll see the
//         // application has a blue toolbar. Then, without quitting the app, try
//         // changing the primarySwatch below to Colors.green and then invoke
//         // "hot reload" (press "r" in the console where you ran "flutter run",
//         // or simply save your changes to "hot reload" in a Flutter IDE).
//         // Notice that the counter didn't reset back to zero; the application
//         // is not restarted.
//         primarySwatch: Colors.green,
//       ),
//       home: const viewinterviewPage(title: 'Flutter Demo Home Page'),
//       routes: {
//
//       },
//     );
//   }
// }
//
// class viewinterviewPage extends StatefulWidget {
//   const viewinterviewPage({super.key, required this.title});
//
//   // This widget is the home page of your application. It is stateful, meaning
//   // that it has a State object (defined below) that contains fields that affect
//   // how it looks.
//
//   // This class is the configuration for the state. It holds the values (in this
//   // case the title) provided by the parent (in this case the App widget) and
//   // used by the build method of the State. Fields in a Widget subclass are
//   // always marked "final".
//
//   final String title;
//
//   @override
//   State<viewinterviewPage> createState() => _viewinterviewPageState();
// }
//
// class _viewinterviewPageState extends State<viewinterviewPage> {
//   int _counter = 0;
//
//   _viewinterviewPageState() {
//     load();
//   }
//
//
//
//   List<String> ccid_ = <String>[];
//   List<String> timeleft_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> lattitude_ = <String>[];
//   List<String> longitude_ = <String>[];
//
//
//   Future<void> load() async {
//     List<String> ccid = <String>[];
//     List<String> timeleft = <String>[];
//     List<String> date = <String>[];
//     List<String> lattitude = <String>[];
//     List<String> longitude = <String>[];
//
//
//
//
//     try {
//       final pref=await SharedPreferences.getInstance();
//       String lid= pref.getString("lid").toString();
//       String ip= pref.getString("url").toString();
//       // String lid= pref.getString("lid").toString();
//
//       String url=ip+"/view_interview_details";
//       print(url);
//       var data = await http.post(Uri.parse(url), body: {
//         'lid':lid
//       });
//
//       var jsondata = json.decode(data.body);
//       String status = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       print(arr);
//
//       print(arr.length);
//
//       // List<String> schid_ = <String>[];
//       // List<String> Name_ = <String>[];
//       // List<String> type_ = <String>[];
//
//       for (int i = 0; i < arr.length; i++) {
//
//         ccid.add(arr[i]['id'].toString());
//         date.add(arr[i]['date'].toString());
//         timeleft.add(arr[i]['timeleft'].toString());
//         lattitude.add(arr[i]['lattitude'].toString());
//         longitude.add(arr[i]['longitude'].toString());
//         // Phone.add(arr[i]['phone'].toString());
//         // department.add(arr[i]['department'].toString());
//         // age.add(arr[i]['age'].toString());
//         // gender.add(arr[i]['gender'].toString());
//       }
//       setState(() {
//         ccid_ = ccid;
//         date_ = date;
//         timeleft_ = timeleft;
//         lattitude_ = lattitude;
//         longitude_ = longitude;
//
//       });
//       print(status);
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//       //there is error during converting file image to base64 encoding.
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // This method is rerun every time setState is called, for instance as done
//     // by the _incrementCounter method above.
//     //
//     // The Flutter framework has been optimized to make rerunning build methods
//     // fast, so that you can just rebuild anything that needs updating rather
//     // than having to individually change instances of widgets.
//     return Scaffold(
//         appBar: AppBar(
//             title: new Text(
//               "View Interview Details",
//               style: new TextStyle(color: Colors.white),
//             ),
//             leading: new IconButton(
//               icon: new Icon(Icons.arrow_back),
//               onPressed: () {
//                 Navigator.pop(context);
//                 // Navigator.pushNamed(context, '/home');
//                 // Navigator.push(context, MaterialPageRoute(builder: (context) => const  MyHomePage(title: '',)),);
//                 print("Hello");
//                 // Navigator.push(
//                 //   context,
//                 //   MaterialPageRoute(builder: (context) => ThirdScreen()),
//                 // );
//               },
//             )
//         ),
//
//         body:
//
//
//
//
//         ListView.builder(
//           physics: BouncingScrollPhysics(),
//           // padding: EdgeInsets.all(5.0),
//           // shrinkWrap: true,
//           itemCount: ccid_.length,
//           itemBuilder: (BuildContext context, int index) {
//             return ListTile(
//                 onTap: () {
//
//
//
//
//                 },
//                 title: Padding(
//                   padding: const EdgeInsets.all(4.0),
//                   child: Column(
//                     children: [
//
//
//                       Container(
//                         width: MediaQuery. of(context). size. width,
//                         height: 300,
//                         child: Card(
//                           clipBehavior: Clip.antiAliasWithSaveLayer,
//                           child: Column(
//                             children: [
//
//                               SizedBox(height: 16,),
//
//                               Row(
//
//                                 children: [
//                                   SizedBox(
//                                     width: 10,
//                                   ),
//
//                                   Flexible(flex: 2, fit: FlexFit.loose, child: Row(children: [Text("Date")])),
//                                   Flexible(flex: 3, fit: FlexFit.loose, child: Row(children: [Text(date_[index])])),
//
//                                   // Text("Place"),
//                                   // Text(place_[index])
//                                 ],
//                               ),
//
//
//                               SizedBox(height: 16,),Row(
//
//                                 children: [
//                                   SizedBox(
//                                     width: 10,
//                                   ),
//
//                                   Flexible(flex: 2, fit: FlexFit.loose, child: Row(children: [Text("Time")])),
//                                   Flexible(flex: 3, fit: FlexFit.loose, child: Row(children: [Text(timeleft_[index])])),
//
//                                   // Text("Place"),
//                                   // Text(place_[index])
//                                 ],
//                               ),
//                               SizedBox(height: 16,),
//                               Row(
//
//                                 children: [
//                                   SizedBox(
//                                     width: 10,
//                                   ),
//
//                                   Flexible(flex: 2, fit: FlexFit.loose, child: Row(children: [Text("Lattitude")])),
//                                   Flexible(flex: 3, fit: FlexFit.loose, child: Row(children: [Text(lattitude_[index])])),
//
//                                   // Text("Place"),
//                                   // Text(place_[index])
//                                 ],
//                               ),
//                               SizedBox(height: 16,),
//                               Row(
//
//                                 children: [
//                                   SizedBox(
//                                     width: 10,
//                                   ),
//
//                                   Flexible(flex: 2, fit: FlexFit.loose, child: Row(children: [Text("Longitude")])),
//                                   Flexible(flex: 3, fit: FlexFit.loose, child: Row(children: [Text(longitude_[index])])),
//
//                                   // Text("Place"),
//                                   // Text(place_[index])
//                                 ],
//                               ),
//
//
//
//                             ],
//                           ),
//
//                           elevation: 5,
//                           margin: EdgeInsets.all(5),
//                         ),
//                       ),
//
//
//
//
//
//                     ],
//                   ),
//                 )
//
//
//             );
//           },
//
//         )
//
//
//       // This trailing comma makes auto-formatting nicer for build methods.
//     );
//   }
//
//
//
//
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class viewinterview extends StatefulWidget {
  const viewinterview({Key? key}) : super(key: key);

  @override
  _viewinterviewState createState() => _viewinterviewState();
}

class _viewinterviewState extends State<viewinterview> {
  List<String> interviewIds = [];
  List<String> dates = [];
  List<String> timeLefts = [];
  List<String> providerNames = [];
  List<String> providerPlaces = [];
  List<String> logos = [];

  @override
  void initState() {
    super.initState();
    loadInterviewDetails();
  }

  Future<void> loadInterviewDetails() async {
    final pref = await SharedPreferences.getInstance();
    String lid = pref.getString('lid') ?? "";
    String ip = pref.getString('url') ?? "";
    String url = "$ip/assign_interview_details";

    try {
      final response = await http.post(Uri.parse(url), body: {'lid': lid});
      final jsonData = json.decode(response.body);
      if (jsonData['status'] == 'ok') {
        var data = jsonData['data'];
        List<String> ids = [];
        List<String> dateList = [];
        List<String> timeLeftList = [];
        List<String> nameList = [];
        List<String> placeList = [];
        List<String> logoList = [];
        for (var item in data) {
          ids.add(item['id'].toString());
          dateList.add(item['date']);
          timeLeftList.add(item['timeleft']);
          nameList.add(item['provider_name']);
          placeList.add(item['provider_place']);
          logoList.add(item['logo']);
        }
        setState(() {
          interviewIds = ids;
          dates = dateList;
          timeLefts = timeLeftList;
          providerNames = nameList;
          providerPlaces = placeList;
          logos = logoList;
        });
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('View Interview Details'),
      ),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: interviewIds.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8.0),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Provider details: Logo, Name, and Place
                  Row(
                    children: [
                      // Provider logo on left
                      logos[index].isNotEmpty
                          ? ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: Image.network(
                          logos[index],
                          height: 60,
                          width: 60,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                height: 60,
                                width: 60,
                                color: Colors.grey,
                                child: const Icon(Icons.error),
                              ),
                        ),
                      )
                          : Container(
                        height: 60,
                        width: 60,
                        color: Colors.grey,
                        child: const Icon(Icons.error),
                      ),
                      const SizedBox(width: 12),
                      // Provider name (bold) and place
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              providerNames[index],
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              providerPlaces[index],
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Interview Date
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 16),
                      const SizedBox(width: 6),
                      Text("Date: ${dates[index]}"),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Time Left
                  Row(
                    children: [
                      const Icon(Icons.timer, size: 16),
                      const SizedBox(width: 6),
                      Text("Time: ${timeLefts[index]}"),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
