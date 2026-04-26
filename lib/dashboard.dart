import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';
import 'controlpage.dart';

class Dashboard extends StatefulWidget {
  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final ref = FirebaseDatabase.instance.ref("system");
  StreamSubscription<DatabaseEvent>? _subscription;

  bool _startAnimation = false;

  int pir = 0, ir = 0, led = 0, buzzer = 0;
  double temp = 0.0, hum = 0.0;

  @override
  void initState() {
    super.initState();

    _subscription = ref.onValue.listen((event) {
      if (event.snapshot.value == null) return;
      final data = Map<String, dynamic>.from(event.snapshot.value as Map);
      if (mounted) {
        setState(() {
          pir = int.tryParse(data["pir"]?.toString() ?? "0") ?? 0;
          ir = int.tryParse(data["ir"]?.toString() ?? "0") ?? 0;
          led = int.tryParse(data["led"]?.toString() ?? "0") ?? 0;
          buzzer = int.tryParse(data["buzzer"]?.toString() ?? "0") ?? 0;
          temp = double.tryParse(data["temperature"]?.toString() ?? "0") ?? 0.0;
          hum = double.tryParse(data["humidity"]?.toString() ?? "0") ?? 0.0;
        });
      }
    });

    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        setState(() => _startAnimation = true);
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  Future<void> confirmSignOut() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Sign Out"),
        content: const Text("Are you sure you want to log out?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              Navigator.of(context).popUntil((route) => route.isFirst);
              await FirebaseAuth.instance.signOut();
            },
            child: const Text("Logout", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8D6),
      appBar: AppBar(
        title: const Text("Smart Home Dashboard"),
        backgroundColor: Colors.orange,
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ControlPage())),
          ),
          IconButton(icon: const Icon(Icons.logout), onPressed: confirmSignOut),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.9,
          children: [
            buildCard("PIR Sensor", pir == 1 ? "MOTION" : "NO MOTION", Colors.blue, pir.toDouble(), 0),
            buildCard("IR Sensor", ir == 0 ? "OBJECT" : "CLEAR", ir == 0 ? Colors.red : Colors.green, ir.toDouble(), 1),
            buildCard("LED Status", led == 1 ? "ON" : "OFF", Colors.red, led.toDouble(), 2),
            buildCard("Buzzer", buzzer == 1 ? "ACTIVE" : "OFF", Colors.deepPurple, buzzer.toDouble(), 3),
            buildCard("Temperature", "${temp.toStringAsFixed(1)} °C", Colors.orange, temp, 4),
            buildCard("Humidity", "${hum.toStringAsFixed(1)} %", Colors.teal, hum, 5),
          ],
        ),
      ),
    );
  }

  Widget buildCard(String title, String value, Color color, double dataValue, int index) {
    return AnimatedPadding(
      duration: Duration(milliseconds: 600 + (index * 150)),
      curve: Curves.easeOutQuart,
      padding: _startAnimation ? EdgeInsets.zero : const EdgeInsets.only(top: 100),
      child: AnimatedOpacity(
        duration: Duration(milliseconds: 400 + (index * 150)),
        opacity: _startAnimation ? 1.0 : 0.0,
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey[700])),
                const SizedBox(height: 8),
                Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
                const SizedBox(height: 12),
                Expanded(
                  child: LineChart(
                    LineChartData(
                      minY: 0,
                      maxY: title == "Temperature" ? 50 : (title == "Humidity" ? 100 : 1.5),
                      gridData: FlGridData(show: false),
                      titlesData: FlTitlesData(show: false),
                      borderData: FlBorderData(show: false),
                      lineBarsData: [
                        LineChartBarData(
                          spots: [FlSpot(0, 0), FlSpot(1, dataValue)],
                          isCurved: true,
                          barWidth: 3,
                          dotData: FlDotData(show: false),
                          color: color,
                          belowBarData: BarAreaData(show: true, color: color.withOpacity(0.1)),
                        ),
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