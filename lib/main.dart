import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Transport {
  String name;
  double fare;
  String timing;
  Transport({required this.name, required this.fare, required this.timing});
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<Transport> transportList = [
    Transport(name: "City Bus", fare: 15, timing: "07:00 AM - 09:00 PM"),
    Transport(name: "Metro Train", fare: 30, timing: "06:00 AM - 10:00 PM"),
    Transport(name: "Auto Rickshaw", fare: 25, timing: "24 Hours"),
    Transport(name: "Taxi Service", fare: 120, timing: "24 Hours"),
    Transport(name: "Local Train", fare: 10, timing: "05:30 AM - 11:00 PM")
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Local Transport Scheduler",
      home: Scaffold(
        appBar: AppBar(
          title: Text('Schedule Your Transport'),
          backgroundColor: Color.fromARGB(255, 95, 162, 255),
          centerTitle: true,
        ),
        body: ListView.builder(
          itemCount: transportList.length,
          itemBuilder: (context, index) {
            final transport = transportList[index];

            return Column(
              children: [
                SizedBox(height: 10),
                ListTile(
                  leading: CircleAvatar(
                    child: Text(transport.name[0]),
                  ),
                  title: Text(transport.name),
                  subtitle: Text("Fare: ₹${transport.fare} | Timing: ${transport.timing}"),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Transport Schedule"),
                          content: Text("You scheduled ${transport.name}!"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("OK"),
                            )
                          ],
                        ),
                      );
                    },
                    child: Text("Schedule"),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${transport.name} selected"),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
