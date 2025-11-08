import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mental Wellness Journal',
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Mental Wellness Journal',
            style: TextStyle(fontSize: 20, letterSpacing: 2),
          ),
          backgroundColor: const Color.fromARGB(255, 144, 224, 239), // soft wellness color
        ),
        body: ListView(
          children: [
            WellnessItem(
                activityName: 'Meditation',
                imageUrl: 'assets/images/download.jpg',
                duration: 20),
            WellnessItem(
                activityName: 'Journaling',
                imageUrl: 'assets/images/journal.jpg',
                duration: 15),
            WellnessItem(
                activityName: 'Exercise',
                imageUrl: 'assets/images/exercise.jpg',
                duration: 30),
            WellnessItem(
                activityName: 'Reading',
                imageUrl: 'assets/images/reading.jpg',
                duration: 25),
            WellnessItem(
                activityName: 'Relaxation',
                imageUrl: 'assets/images/relax.jpg',
                duration: 10),
          ],
        ),
      ),
    );
  }
}

class WellnessItem extends StatelessWidget {
  final String activityName, imageUrl;
  final double duration; // duration in minutes

  WellnessItem(
      {super.key,
      required this.activityName,
      required this.imageUrl,
      required this.duration});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey, width: 0.5),
      ),
      elevation: 1,
      color: Colors.white,
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            color: Colors.grey[200],
            width: 150,
            height: 150,
            child:
                Image.asset(imageUrl, width: 110, height: 100, fit: BoxFit.cover),
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                activityName,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 20),
              Text(
                "$duration min",
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal, foregroundColor: Colors.white),
                  child: Text('Start'))
            ],
          ),
        ],
      ),
    );
  }
}
