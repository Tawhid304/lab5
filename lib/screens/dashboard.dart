import 'package:flutter/material.dart';
import 'heart_rate_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String result = "No Feedback Yet";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Health Monitoring System", style: TextStyle(fontSize: 20)),
          SizedBox(height: 20),

          Text("Feedback: $result"),

          SizedBox(height: 20),

          ElevatedButton(
            onPressed: () async {
              final feedback = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HeartRatePage()),
              );

              if (feedback != null) {
                setState(() {
                  result = feedback;
                });
              }
            },
            child: Text("Start Monitoring"),
          ),
        ],
      ),
    );
  }
}
