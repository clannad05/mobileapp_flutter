import 'package:flutter/material.dart';
import 'dashboard.dart';
import 'controlpage.dart';
import 'informationpage.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 1. Animation Trigger
  bool _animate = false;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 150), () {
      setState(() {
        _animate = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8D6),
      appBar: AppBar(
        title: const Text("Smart IoT Home"),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            _buildMenuCard(
              context,
              index: 0,
              title: "GO TO DASHBOARD 📊",
              colors: [Colors.blue, Colors.lightBlueAccent],
              destination: Dashboard(),
            ),
            const SizedBox(height: 20),
            _buildMenuCard(
              context,
              index: 1,
              title: "GO TO CONTROL 🎛️",
              colors: [Colors.green, Colors.lightGreen],
              destination: ControlPage(),
            ),
            const SizedBox(height: 20),
            _buildMenuCard(
              context,
              index: 2,
              title: "SYSTEM INFO ℹ️",
              colors: [Colors.purple, Colors.purpleAccent],
              destination: InformationPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context,
      {required int index,
        required String title,
        required List<Color> colors,
        required Widget destination}) {


    return AnimatedPadding(

      duration: Duration(milliseconds: 600 + (index * 150)),
      curve: Curves.easeOutQuart,
      padding: _animate
          ? const EdgeInsets.symmetric(vertical: 0)
          : const EdgeInsets.only(top: 100),
      child: AnimatedOpacity(
        duration: Duration(milliseconds: 400 + (index * 150)),
        opacity: _animate ? 1.0 : 0.0,
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => destination),
            );
          },
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Container(
              height: 140,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: colors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}