import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int initial_water = 0;
  int intake_capacity = 2500;

  void addWater(int amount) {
    setState(() {
      if (initial_water != intake_capacity) {
        initial_water += amount;
      }
    });
  }

  void resetWater() {
    setState(() {
      initial_water = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Drink Water"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Start Drinking Water!",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 60),
            Stack(
              children: [
                Container(
                  height: 250,
                  width: 250,
                  decoration: BoxDecoration(shape: BoxShape.circle),
                  child: CircularProgressIndicator(
                    backgroundColor: Colors.grey,
                    color: Colors.blue,
                    strokeWidth: 15,
                    value: (initial_water / intake_capacity),
                  ),
                ),
                Container(
                  height: 250,
                  width: 250,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    // boxShadow: [
                    // BoxShadow(
                    // color: Colors.grey,
                    // blurRadius: 6,
                    // offset: Offset(2, 2),
                    // ),
                    //],
                  ),
                ),
                Positioned(
                  bottom: 0,
                  child: Container(
                    height: 125,
                    width: 250,
                    decoration: BoxDecoration(
                      color: Colors.lightBlue[300],
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(240),
                        bottomRight: Radius.circular(240),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 50,
                  bottom: 50,
                  right: 50,
                  left: 50,
                  child: Image.asset(
                    "assets/images/water-glass.png",
                    height: 150,
                    width: 150,
                  ),
                ),
                Positioned(
                  top: 35,
                  right: 100,
                  child: Text(
                    initial_water.toString() + "ml",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  right: 100,
                  child: Icon(
                    Icons.favorite,
                    size: 40,
                    color: Colors.blueAccent[700],
                  ),
                ),
                Positioned(
                  bottom: 15,
                  right: 90,
                  child: IconButton(
                    icon: Icon(Icons.add, color: Colors.white, size: 30),
                    onPressed: () {
                      addWater(250);
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            IconButton(
              icon: Icon(
                Icons.settings_backup_restore_outlined,
                color: Colors.blueAccent,
                size: 50,
              ),
              onPressed: () {
                resetWater();
              },
            ),
          ],
        ),
      ),
    );
  }
}
