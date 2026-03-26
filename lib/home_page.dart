import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F6),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            Transform.translate(
              offset: const Offset(0, -30), // Overlap effect like the image
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    _buildIrrigationStatusCard(),
                    const SizedBox(height: 16),
                    _buildQuickStats(),
                    const SizedBox(height: 16),
                    _buildNextWateringBanner(),
                    const SizedBox(height: 20),
                    _buildSensorAndAnalysisSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // 1. Header with Gradient and Weather
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 60),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF397395), Color(0xFF67B0D1)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Smart Garden", 
                style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
                child: const Icon(Icons.notifications_none, color: Colors.white, size: 20),
              )
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Green Valley Farm", style: TextStyle(color: Colors.white, fontSize: 16)),
                  Text("April 24, 09:45 AM", style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.wb_sunny_rounded, color: Colors.yellow, size: 28),
                  const SizedBox(width: 8),
                  const Text("26°", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w500)),
                  const Text(" Sunny", style: TextStyle(color: Colors.white70, fontSize: 14)),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  // 2. Irrigation Status Card
  Widget _buildIrrigationStatusCard() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1585320806297-9794b3e4eeae?q=80&w=1000'),
          fit: BoxFit.cover,
        ),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Stack(
        children: [
          Positioned(
            top: 15,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.8), borderRadius: BorderRadius.circular(20)),
                child: const Text("Irrigation Status", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 3. Stat Cards
  Widget _buildQuickStats() {
    return Row(
      children: [
        _statCard("Soil Moisture", "72%", "Optimal", const Color(0xFF4CAF50)),
        const SizedBox(width: 10),
        _statCard("Water Tank", "85%", "Full", const Color(0xFF2196F3)),
        const SizedBox(width: 10),
        _statCard("Last Watering", "15", "min ago", const Color(0xFFFBC02D)),
      ],
    );
  }

  Widget _statCard(String title, String val, String sub, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(val, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                if (title == "Last Watering") const SizedBox(width: 2),
                Text(title == "Last Watering" ? "" : " %", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 4),
            Text(sub, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            LinearProgressIndicator(value: 0.7, color: color, backgroundColor: color.withOpacity(0.1), minHeight: 4),
          ],
        ),
      ),
    );
  }

  // 4. Next Watering Banner
  Widget _buildNextWateringBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF5387A5), Color(0xFF7CB3D1)]),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Next Watering in :", style: TextStyle(color: Colors.white, fontSize: 14)),
          Text("1 hr 20 min", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        ],
      ),
    );
  }

  // 5. Sensor Readings and Reports
  Widget _buildSensorAndAnalysisSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Sensor Readings", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              GridView.count(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                children: [
                  _sensorCircle(Icons.eco, "21°C", "Soil Temp", Colors.orange),
                  _sensorCircle(Icons.water_drop, "65%", "Air Humidity", Colors.blue),
                  _sensorCircle(Icons.wb_sunny, "7800", "Sunlight", Colors.yellow[700]!),
                  _sensorCircle(Icons.grass, "6.4", "pH Level", Colors.green),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Analysis & Reports", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: ["Week", "Month", "Year"].map((label) => 
                        Text(label, style: TextStyle(fontSize: 10, color: label == "Week" ? Colors.blue : Colors.grey, fontWeight: FontWeight.bold))
                      ).toList(),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(height: 100, child: LineChart(_dummyChartData())),
                    const Divider(),
                    _reportItem(Icons.water_drop_outlined, "Water Usage", "120 L Today"),
                    const SizedBox(height: 8),
                    _reportItem(Icons.eco_outlined, "Crop Health", "Good Condition"),
                  ],
                ),
              ),
            ],
          ),
        )
      ],
    );
  }

  Widget _sensorCircle(IconData icon, String val, String label, Color color) {
    return Container(
      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 24),
          Text(val, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          Text(label, style: const TextStyle(fontSize: 8, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _reportItem(IconData icon, String title, String data) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.green),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold)),
              Text(data, style: const TextStyle(fontSize: 9, color: Colors.grey)),
            ],
          ),
        ),
        const Icon(Icons.chevron_right, size: 14, color: Colors.grey),
      ],
    );
  }

  LineChartData _dummyChartData() {
    return LineChartData(
      gridData: const FlGridData(show: false),
      titlesData: const FlTitlesData(show: false),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          spots: [const FlSpot(0, 3), const FlSpot(1, 4), const FlSpot(2, 3.5), const FlSpot(3, 5), const FlSpot(4, 4)],
          isCurved: true,
          color: Colors.blue,
          barWidth: 2,
          dotData: const FlDotData(show: false),
        ),
        LineChartBarData(
          spots: [const FlSpot(0, 2), const FlSpot(1, 2.5), const FlSpot(2, 4), const FlSpot(3, 3), const FlSpot(4, 4.5)],
          isCurved: true,
          color: Colors.orange,
          barWidth: 2,
          dotData: const FlDotData(show: false),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      backgroundColor: const Color(0xFF1E3A4A),
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white54,
      selectedFontSize: 10,
      unselectedFontSize: 10,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Dashboard'),
        BottomNavigationBarItem(icon: Icon(Icons.settings_input_component), label: 'Controls'),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Reports'),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
      ],
    );
  }
}