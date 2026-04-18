import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  List<Map<String, dynamic>> mData = [
    {"name": "Raman", "bgColor": Colors.amber},
    {"name": "Raghav", "bgColor": Colors.blue},
    {"name": "Rajeev", "bgColor": Colors.green},
    {"name": "Yogesh", "bgColor": Colors.blueGrey},
    {"name": "Raminder", "bgColor": Colors.purple},
    {"name": "Raghvendra", "bgColor": Colors.orange},
    {"name": "Riya", "bgColor": Colors.brown},
    {"name": "Rajveer", "bgColor": Colors.cyan},

    {"name": "Raman", "bgColor": Colors.amber},
    {"name": "Raghav", "bgColor": Colors.blue},
    {"name": "Rajeev", "bgColor": Colors.green},
    {"name": "Yogesh", "bgColor": Colors.blueGrey},
    {"name": "Raminder", "bgColor": Colors.purple},
    {"name": "Raghvendra", "bgColor": Colors.orange},
    {"name": "Riya", "bgColor": Colors.brown},
    {"name": "Rajveer", "bgColor": Colors.cyan},

    {"name": "Raman", "bgColor": Colors.amber},
    {"name": "Raghav", "bgColor": Colors.blue},
    {"name": "Rajeev", "bgColor": Colors.green},
    {"name": "Yogesh", "bgColor": Colors.blueGrey},
    {"name": "Raminder", "bgColor": Colors.purple},
    {"name": "Raghvendra", "bgColor": Colors.orange},
    {"name": "Riya", "bgColor": Colors.brown},
    {"name": "Rajveer", "bgColor": Colors.cyan},
  ];

  /*Container(
              width: double.infinity,
              height: 50,
              color: mData[index]["bgColor"],
              margin: EdgeInsets.only(bottom: 11),
              child: Center(
                child: Text(mData[index]["name"], style: TextStyle(color: Colors.white)),
              ),
            );*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xffdcff84), title: Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: mData.length,
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 250,
          childAspectRatio:
          MediaQuery.of(context).orientation == Orientation.portrait
              ? 9 / 16
              : 16 / 9,
          mainAxisSpacing: 11,
          crossAxisSpacing: 11,
        ), itemBuilder: (_, index){
          return Container(
            color: mData[index]["bgColor"],
            child: Center(
              child: Text(mData[index]["name"]),
            ),
          );
        }),
      )
    );
  }
}

///ListView.builder(
//           itemCount: mData.length,
//             itemBuilder: (_, index){
//
//               print("Item built : $index");
//
//               return Container(
//                 width: 200,
//                 height: 100,
//                 color: mData[index]["bgColor"],
//                 margin: EdgeInsets.only(bottom: 11),
//                 child: Center(
//                   child: Text(
//                       mData[index]["name"], style: TextStyle(color: Colors.white)),
//                 ),
//               );
//             }
//         )

///ListView(
//           children: mData.map((eachMap){
//             return Container(
//               width: 200,
//               height: 100,
//               color: eachMap["bgColor"],
//               margin: EdgeInsets.only(bottom: 11),
//               child: Center(
//                 child: Text(eachMap["name"], style: TextStyle(color: Colors.white)),
//               ),
//             );
//           }).toList()
//         ),

///List.generate(mData.length, (index){
//             return Container(
//               width: double.infinity,
//               height: 50,
//               color: mData[index]["bgColor"],
//               margin: EdgeInsets.only(bottom: 11),
//               child: Center(
//                 child: Text(mData[index]["name"], style: TextStyle(color: Colors.white)),
//               ),
//             );
//           }),
