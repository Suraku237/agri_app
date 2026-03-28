import 'package:flutter/material.dart';
import 'control_page.dart'; 
import 'reports_screen.dart';
import 'settings.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  bool _isDarkMode = false; 

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  void _toggleTheme(bool newValue) {
    setState(() => _isDarkMode = newValue);
  }

  @override
  Widget build(BuildContext context) {
    final Color bgColor = _isDarkMode ? const Color(0xFF0D1B23) : const Color(0xFFF4F7F6);

    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          IndexedStack(
            index: _selectedIndex,
            children: [
              _buildDashboardHome(), 
              ControlScreen(isDark: _isDarkMode), 
              ReportsScreen(isDark: _isDarkMode),
              SettingsScreen(isDark: _isDarkMode, onThemeChanged: _toggleTheme),
            ],
          ),
          
          // --- 1. LOCAL DECORATIVE GRASS ---
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Image.asset(
                'assets/images/grass.png',
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildDashboardHome() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHeader(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                _buildIrrigationStatusCard(),
                const SizedBox(height: 16),
                _buildTopStatsRow(),
                const SizedBox(height: 16),
                _buildNextWateringBanner(),
                const SizedBox(height: 20),
                
                // --- 2. SENSORS & ANALYSIS ROW ---
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // LEFT COLUMN: SENSORS
                    Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          const Text("Sensor Readings", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54)),
                          const SizedBox(height: 15),
                          _sensorCircle("21°C", "Soil Temp", Colors.orange, Icons.thermostat),
                          const SizedBox(height: 12),
                          _sensorCircle("65%", "Air Humidity", Colors.blue, Icons.water_drop),
                          const SizedBox(height: 12),
                          _sensorCircle("7800", "LUX", Colors.amber, Icons.wb_sunny),
                          const SizedBox(height: 12),
                          _sensorCircle("6.4", "PH Level", Colors.green, Icons.science),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    // RIGHT COLUMN: ANALYSIS CARD
                    Expanded(
                      flex: 7,
                      child: _buildAnalysisCard(),
                    ),
                  ],
                ),
                const SizedBox(height: 120), 
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 40),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _isDarkMode 
            ? [const Color(0xFF0D1B23), const Color(0xFF1E3A4A)]
            : [const Color(0xFF1E3A4A), const Color(0xFF397395)],
          begin: Alignment.topCenter, end: Alignment.bottomCenter,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Smart Garden", style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
              Text("Green Valley Farm", style: TextStyle(color: Colors.white, fontSize: 18)),
              Text("April 24, 09:45 AM", style: TextStyle(color: Colors.white60, fontSize: 12)),
            ],
          ),
          Column(
            children: [
              const Icon(Icons.wb_sunny_rounded, color: Colors.yellow, size: 36),
              Text("26° Sunny", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildIrrigationStatusCard() {
    return Transform.translate(
      offset: const Offset(0, -20),
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          image: const DecorationImage(
            image: AssetImage('assets/images/irrigation.jpg'),
            fit: BoxFit.cover,
          ),
          boxShadow: [const BoxShadow(color: Colors.black26, blurRadius: 10)],
        ),
        child: const Center(
          child: Text("—— Irrigation Status ——", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, backgroundColor: Colors.black26)),
        ),
      ),
    );
  }

  Widget _buildTopStatsRow() {
    return Row(
      children: [
        _statBox("Soil Moisture", "72%", "Optimal", Colors.green),
        const SizedBox(width: 8),
        _statBox("Water Tank", "85%", "Full", Colors.blue),
        const SizedBox(width: 8),
        _statBox("Last Watering", "15", "min ago", Colors.orange),
      ],
    );
  }

  Widget _statBox(String label, String val, String sub, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
            Text(val, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(sub, style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            LinearProgressIndicator(value: 0.7, color: color, backgroundColor: color.withOpacity(0.1), minHeight: 3),
          ],
        ),
      ),
    );
  }

  Widget _buildNextWateringBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF397395), Color(0xFF67B0D1)]),
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Next Watering in :", style: TextStyle(color: Colors.white, fontSize: 16)),
          Text("1 hr 20 min", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildAnalysisCard() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 5)]),
      child: Column(
        children: [
          const Text("Analysis & Reports", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ["Week", "Month", "Year"].map((t) => Text(t, style: TextStyle(fontSize: 10, color: t == "Week" ? Colors.blue : Colors.grey))).toList(),
          ),
          const SizedBox(height: 15),
          // --- LOCAL CHART IMAGE ---
          Image.asset('assets/images/analysis_chart.png', height: 100), 
          const SizedBox(height: 15),
          _reportItem(Icons.water_drop, "Water Usage", "120 L Today", Colors.blue),
          const SizedBox(height: 10),
          _reportItem(Icons.eco, "Crop Health", "Good Condition", Colors.green),
        ],
      ),
    );
  }

  Widget _sensorCircle(String val, String label, Color color, IconData icon) {
    return Container(
      width: 75,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 5)]),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          Text(val, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          Text(label, style: const TextStyle(fontSize: 8, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _reportItem(IconData icon, String title, String sub, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 8),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
          Text(sub, style: const TextStyle(fontSize: 9, color: Colors.grey)),
        ])
      ],
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      backgroundColor: const Color(0xFF0D1B23),
      type: BottomNavigationBarType.fixed,
      currentIndex: _selectedIndex, 
      onTap: _onItemTapped,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white54,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.settings_input_component), label: 'Controls'),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Reports'),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
      ],
    );
  }
}