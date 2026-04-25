import 'dart:math';

import 'package:flutter/material.dart';
import 'package:list_grip_exp_492/app_constants.dart';
import 'package:list_grip_exp_492/app_routes.dart';
import 'package:list_grip_exp_492/detail_page.dart';
import 'package:list_grip_exp_492/my_app_bar.dart';
import 'package:list_grip_exp_492/setting_page.dart';

class HomePage extends StatelessWidget {
  List<String> mWallPapers = [
    "https://images.pexels.com/photos/26734452/pexels-photo-26734452.jpeg?_gl=1*1x4v2pz*_ga*OTU4NzgyMzA1LjE3MTcwNjA5MzE.*_ga_8JE65Q40S6*czE3NzY5NjM5MDYkbzI0JGcxJHQxNzc2OTY0MTE4JGozMyRsMCRoMA..",
    "https://images.pexels.com/photos/13199593/pexels-photo-13199593.jpeg?_gl=1*1vu9k2n*_ga*OTU4NzgyMzA1LjE3MTcwNjA5MzE.*_ga_8JE65Q40S6*czE3NzY5NjM5MDYkbzI0JGcxJHQxNzc2OTYzOTEyJGo1NCRsMCRoMA..",
    "https://images.pexels.com/photos/36583427/pexels-photo-36583427.png?_gl=1*z4x2n7*_ga*OTU4NzgyMzA1LjE3MTcwNjA5MzE.*_ga_8JE65Q40S6*czE3NzY5NjM5MDYkbzI0JGcxJHQxNzc2OTY0MjExJGoyOCRsMCRoMA..",
    "https://images.pexels.com/photos/36552501/pexels-photo-36552501.jpeg?_gl=1*1urubn1*_ga*OTU4NzgyMzA1LjE3MTcwNjA5MzE.*_ga_8JE65Q40S6*czE3NzY5NjM5MDYkbzI0JGcxJHQxNzc2OTY0MjE0JGoyNSRsMCRoMA..",
    "https://images.pexels.com/photos/7291224/pexels-photo-7291224.jpeg?_gl=1*qyewul*_ga*OTU4NzgyMzA1LjE3MTcwNjA5MzE.*_ga_8JE65Q40S6*czE3NzY5NjM5MDYkbzI0JGcxJHQxNzc2OTY0MjMyJGo3JGwwJGgw",
    "https://images.pexels.com/photos/14743734/pexels-photo-14743734.png?_gl=1*1nvmf7k*_ga*OTU4NzgyMzA1LjE3MTcwNjA5MzE.*_ga_8JE65Q40S6*czE3NzY5NjM5MDYkbzI0JGcxJHQxNzc2OTY0MjMyJGo3JGwwJGgw",
  ];

  List<Map<String, dynamic>> mCatData = [
    {
      "bgImage":
          "https://images.pexels.com/photos/26734452/pexels-photo-26734452.jpeg?_gl=1*1x4v2pz*_ga*OTU4NzgyMzA1LjE3MTcwNjA5MzE.*_ga_8JE65Q40S6*czE3NzY5NjM5MDYkbzI0JGcxJHQxNzc2OTY0MTE4JGozMyRsMCRoMA..",
      "title": "Abstract",
    },
    {
      "bgImage":
          "https://images.pexels.com/photos/13199593/pexels-photo-13199593.jpeg?_gl=1*1vu9k2n*_ga*OTU4NzgyMzA1LjE3MTcwNjA5MzE.*_ga_8JE65Q40S6*czE3NzY5NjM5MDYkbzI0JGcxJHQxNzc2OTYzOTEyJGo1NCRsMCRoMA..",
      "title": "Nature",
    },

    {
      "bgImage":
          "https://images.pexels.com/photos/36583427/pexels-photo-36583427.png?_gl=1*z4x2n7*_ga*OTU4NzgyMzA1LjE3MTcwNjA5MzE.*_ga_8JE65Q40S6*czE3NzY5NjM5MDYkbzI0JGcxJHQxNzc2OTY0MjExJGoyOCRsMCRoMA..",
      "title": "WildLife",
    },
    {
      "bgImage":
          "https://images.pexels.com/photos/36552501/pexels-photo-36552501.jpeg?_gl=1*1urubn1*_ga*OTU4NzgyMzA1LjE3MTcwNjA5MzE.*_ga_8JE65Q40S6*czE3NzY5NjM5MDYkbzI0JGcxJHQxNzc2OTY0MjE0JGoyNSRsMCRoMA..",
      "title": "Rose",
    },
    {
      "bgImage":
          "https://images.pexels.com/photos/7291224/pexels-photo-7291224.jpeg?_gl=1*qyewul*_ga*OTU4NzgyMzA1LjE3MTcwNjA5MzE.*_ga_8JE65Q40S6*czE3NzY5NjM5MDYkbzI0JGcxJHQxNzc2OTY0MjMyJGo3JGwwJGgw",
      "title": "Lion",
    },
    {
      "bgImage":
          "https://images.pexels.com/photos/14743734/pexels-photo-14743734.png?_gl=1*1nvmf7k*_ga*OTU4NzgyMzA1LjE3MTcwNjA5MzE.*_ga_8JE65Q40S6*czE3NzY5NjM5MDYkbzI0JGcxJHQxNzc2OTY0MjMyJGo3JGwwJGgw",
      "title": "Space",
    },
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
      /*appBar: AppBar(
        title: Text('Home'),
        actions: [
          IconButton(
            onPressed: () {
              *//*Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SettingPage()),
              );*//*

              Navigator.pushNamed(context, AppRoutes.ROUTE_SETTING);
            },
            icon: Icon(Icons.settings),
          ),
        ],
      ),*/
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
              Color(0xffD8EDED),
              Colors.white,
            ])
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 160,
                ),
                Text(
                  "Best of Month",
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 11),
                SizedBox(
                  height: 220,
                  child: ListView.builder(
                    itemCount: mWallPapers.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (_, index) {
                      return Container(
                        margin: EdgeInsets.only(right: 11),
                        width: 150,
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(21),
                          image: DecorationImage(
                            image: NetworkImage(mWallPapers[index]),
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 11),
                Text(
                  "The color Tone",
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 11),
                SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 10,
                    itemBuilder: (_, index) {
                      return Container(
                        width: 50,
                        height: 50,
                        margin: EdgeInsets.only(right: 11),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(11),
                          color:
                              Colors.primaries[Random().nextInt(
                                Colors.primaries.length,
                              )],
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 11),
                Text(
                  "Categories",
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 11),
                GridView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 16 / 9,
                    mainAxisSpacing: 11,
                    crossAxisSpacing: 11,
                  ),
                  itemCount: mCatData.length,
                  itemBuilder: (_, index) {
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(11),
                        image: DecorationImage(
                          image: NetworkImage(mCatData[index]["bgImage"]),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Center(
                        child: Text(mCatData[index]["title"], style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold
                        ),),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

///GridView.builder(
//           itemCount: AppConstants.mData.length,
//           gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
//             maxCrossAxisExtent: 250,
//             childAspectRatio:
//                 MediaQuery.of(context).orientation == Orientation.portrait
//                 ? 9 / 16
//                 : 16 / 9,
//             mainAxisSpacing: 11,
//             crossAxisSpacing: 11,
//           ),
//           itemBuilder: (_, index) {
//             return InkWell(
//               onTap: () {
//                 /*Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) =>
//                         DetailPage(name: mData[index]["name"], bgColor: mData[index]["bgColor"]),
//                   ),
//                 );*/
//
//                 Navigator.pushNamed(context, AppRoutes.ROUTE_DETAIL, arguments: index);
//               },
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: AppConstants.mData[index]["bgColor"],
//                   //borderRadius: index==0 ? BorderRadius.circular(21) : BorderRadius.zero,
//                 ),
//                 child: Center(child: Text(AppConstants.mData[index]["name"])),
//               ),
//             );
//           },
//         )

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
