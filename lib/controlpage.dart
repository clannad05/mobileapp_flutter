import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class ControlPage extends StatefulWidget {
  @override
  State<ControlPage> createState() => _ControlPageState();
}

class _ControlPageState extends State<ControlPage> {
  final ref = FirebaseDatabase.instance.ref("system");

  bool led = false;
  bool buzzer = false;
  bool relay = false;
  bool manualMode = false;

  @override
  void initState() {
    super.initState();

    ref.onValue.listen((event) {
      if (event.snapshot.value == null) return;

      // Safe casting of data
      final data = Map<dynamic, dynamic>.from(event.snapshot.value as Map);

      setState(() {
        // We use double-checking to ensure "1" or 1 (int or string) both work
        led = (data["led_control"].toString() == "1");
        buzzer = (data["buzzer_control"].toString() == "1");
        relay = (data["relay_control"].toString() == "1");
        manualMode = (data["manual_mode"].toString() == "1");
      });
    });
  }


  void update(String key, bool value) {
    ref.update({key: value ? 1 : 0});
  }

  Widget buildSwitch({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: SwitchListTile(
        title: Text(
          title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(value ? "Status: ON" : "Status: OFF"),
        secondary: CircleAvatar(
          backgroundColor: value ? color.withOpacity(0.2) : Colors.grey.shade200,
          child: Icon(icon, color: value ? color : Colors.grey, size: 24),
        ),
        value: value,
        onChanged: onChanged,
        activeColor: color,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF8D6),
      appBar: AppBar(
        title: Text("Smart Control Panel"),
        backgroundColor: Colors.purple,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "System Mode",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),


            Card(
              elevation: 2,
              color: manualMode ? Colors.green.shade50 : Colors.blue.shade50,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: SwitchListTile(
                title: Text(
                  manualMode ? "Manual Override Active" : "Automation Active",
                  style: TextStyle(fontWeight: FontWeight.bold, color: manualMode ? Colors.green.shade900 : Colors.blue.shade900),
                ),
                subtitle: Text(manualMode ? "App controls the hardware" : "Sensors control the hardware"),
                secondary: Icon(
                  manualMode ? Icons.touch_app : Icons.settings_input_component,
                  color: manualMode ? Colors.green : Colors.blue,
                ),
                value: manualMode,
                onChanged: (val) {
                  update("manual_mode", val);
                },
              ),
            ),

            Divider(height: 30),
            Text(
              "Manual Controls",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),


            buildSwitch(
              title: "LED Light",
              subtitle: "Room illumination",
              value: led,
              onChanged: (val) => update("led_control", val),
              icon: Icons.lightbulb,
              color: Colors.amber,
            ),


            buildSwitch(
              title: "Security Alarm",
              subtitle: "External buzzer",
              value: buzzer,
              onChanged: (val) => update("buzzer_control", val),
              icon: Icons.notifications_active,
              color: Colors.red,
            ),


            buildSwitch(
              title: "Appliance Relay",
              subtitle: "Fan / High Power Switch",
              value: relay,
              onChanged: (val) => update("relay_control", val),
              icon: Icons.power_settings_new,
              color: Colors.teal,
            ),
          ],
        ),
      ),
    );
  }
}