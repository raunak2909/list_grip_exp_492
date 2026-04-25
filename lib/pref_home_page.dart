import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefHomePage extends StatefulWidget {
  @override
  State<PrefHomePage> createState() => _PrefHomePageState();
}

class _PrefHomePageState extends State<PrefHomePage> {
  String name = "";

  SharedPreferences? prefs;

  TextEditingController nameController = TextEditingController();

  getDataFromPref() async {
    prefs = await SharedPreferences.getInstance();
    name = prefs!.getString("name") ?? "";
    print("name: $name");
    setState(() {

    });
  }

  setDataIntoPref() async {
    prefs = await SharedPreferences.getInstance();
    prefs!.setString("name", nameController.text);
  }

  @override
  void initState() {
    super.initState();
    getDataFromPref();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: Center(
        child: Column(
          children: [
            name!="" ? Text("Welcome, $name!", style: TextStyle(
              fontSize: 21
            ),) : Container(),
            TextField(
              controller: nameController,
            ),
            ElevatedButton(onPressed: (){
              setDataIntoPref();
            }, child: Text('Save'))
          ],
        ),
      ),
    );
  }
}
