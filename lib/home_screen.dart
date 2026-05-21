import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japan_dev_test_v1/introduction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: .all(20),
          child: Center(
            child: Column(
              mainAxisAlignment: .center,
              children: [
                Image.asset("assets/tainex_logo.jpg", width: 250),
                const SizedBox(height: 10),
                Text(
                  "Knowledge Hub",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  key: Key("management"),
                  width: 250,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Get.to(
                        IntroductionScreen(
                          icon: Icons.person,
                          type: "Management",
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(),
                    ),
                    icon: Icon(Icons.arrow_right),
                    iconAlignment: IconAlignment.end,
                    label: Row(
                      children: [
                        Icon(Icons.person),
                        const SizedBox(width: 20),
                        Text("Management"),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                SizedBox(
                  key: Key("venue"),
                  width: 250,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Get.to(
                        IntroductionScreen(
                          icon: Icons.location_on,
                          type: "About the Venue",
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(),
                    ),
                    icon: Icon(Icons.arrow_right),
                    iconAlignment: IconAlignment.end,
                    label: Row(
                      children: [
                        Icon(Icons.location_on),
                        const SizedBox(width: 20),
                        Text("About the Venue"),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                SizedBox(
                  key: Key("public"),
                  width: 250,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Get.to(
                        IntroductionScreen(
                          icon: Icons.sticky_note_2,
                          type: "Public Art",
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(),
                    ),
                    icon: Icon(Icons.arrow_right),
                    iconAlignment: IconAlignment.end,
                    label: Row(
                      children: [
                        Icon(Icons.sticky_note_2),
                        const SizedBox(width: 20),
                        Text("Public Art"),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                SizedBox(
                  key: Key("facilities"),
                  width: 250,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Get.to(
                        IntroductionScreen(
                          icon: Icons.mood,
                          type: "Facilities",
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(),
                    ),
                    icon: Icon(Icons.arrow_right),
                    iconAlignment: IconAlignment.end,
                    label: Row(
                      children: [
                        Icon(Icons.mood),
                        const SizedBox(width: 20),
                        Text("Facilities"),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                SizedBox(
                  key: Key("dining"),
                  width: 250,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Get.to(
                        IntroductionScreen(
                          icon: Icons.star,
                          type: "Dining & Catering",
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(),
                    ),
                    icon: Icon(Icons.arrow_right),
                    iconAlignment: IconAlignment.end,
                    label: Row(
                      children: [
                        Icon(Icons.star),
                        const SizedBox(width: 20),
                        Text("Dining & Catering"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
