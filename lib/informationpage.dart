import 'package:flutter/material.dart';

class InformationPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8D6),
      appBar: AppBar(
        title: const Text("System Information"),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Hardware Components",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),


          _buildSensorCard(
            name: "PIR Motion Sensor",
            model: "HC-SR501",
            description: "Detects human movement by measuring changes in infrared levels.",
            imagePath: "assets/pir.png",
            accentColor: Colors.blue,
          ),


          _buildSensorCard(
            name: "IR Obstacle Sensor",
            model: "TCRT5000",
            description: "Detects obstacles using infrared light reflection.",
            imagePath: "assets/ir.png",
            accentColor: Colors.green,
          ),


          _buildSensorCard(
            name: "DHT Temp & Humidity",
            model: "DHT11",
            description: "Provides live readings of temperature and moisture levels.",
            imagePath: "assets/dht.png",
            accentColor: Colors.orange,
          ),


          _buildSensorCard(
            name: "LED Indicator",
            model: "Visual Output",
            description: "Lights up when sensors are triggered.",
            imagePath: "assets/led.png",
            accentColor: Colors.red,
          ),


          _buildSensorCard(
            name: "Piezo Buzzer",
            model: "Active Buzzer",
            description: "Emits a high-frequency sound to provide an audible alarm when the system is triggered.",
            imagePath: "assets/buzzer.png",
            accentColor: Colors.deepPurple,
          ),

          const Divider(height: 40),
          const Center(
            child: Text(
              "Smart IoT Home v1.0.0",
              style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSensorCard({
    required String name,
    required String model,
    required String description,
    required String imagePath,
    required Color accentColor,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 80,
              width: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: accentColor.withOpacity(0.2)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.image_not_supported, color: accentColor);
                  },
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Model: $model",
                    style: TextStyle(fontSize: 14, color: accentColor, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: TextStyle(fontSize: 14, color: Colors.grey[800], height: 1.3),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}