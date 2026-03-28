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
          // Decorative Grass Image before Bottom Bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Image.network(
                'https://static.vecteezy.com/system/resources/previews/024/244/141/non_2x/lush-green-grass-isolated-on-transparent-background-free-png.png',
                height: 80,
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
                _buildSensorAndAnalysisSection(),
                const SizedBox(height: 120), // Extra space for the grass effect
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
      padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 30),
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Smart Garden", 
                style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              const Text("Green Valley Farm", 
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w400)),
              Text("April 24, 09:45 AM", 
                style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12)),
            ],
          ),
          Column(
            children: [
              const Icon(Icons.wb_sunny_rounded, color: Colors.yellow, size: 34),
              const Text("26° Sunny", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))],
          image: const DecorationImage(
            image: NetworkImage('https://images.unsplash.com/photo-1585320806297-9794b3e4eeae?q=80&w=1000&auto=format&fit=crop'),
            fit: BoxFit.cover,
          ),
        ),
        child: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text("—— Irrigation Status ——", 
              style: TextStyle(color: Colors.black.withOpacity(0.7), fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }

  Widget _buildTopStatsRow() {
    return Row(
      children: [
        _statBox("Soil Moisture", "72%", "Optimal", Colors.green, [Colors.green.shade100, Colors.green]),
        const SizedBox(width: 8),
        _statBox("Water Tank", "85%", "Full", Colors.blue, [Colors.blue.shade100, Colors.blue]),
        const SizedBox(width: 8),
        _statBox("Last Watering", "15", "min ago", Colors.orange, [Colors.orange.shade100, Colors.orange]),
      ],
    );
  }

  Widget _statBox(String label, String val, String sub, Color color, List<Color> progressColors) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: _isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Row(
              children: [
                Text(val, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _isDarkMode ? Colors.white : Colors.black87)),
                const SizedBox(width: 4),
                Text(sub, style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: 0.7, backgroundColor: progressColors[0], color: progressColors[1], minHeight: 4),
          ],
        ),
      ),
    );
  }

  Widget _buildNextWateringBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF397395), Color(0xFF67B0D1)]),
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Next Watering in :", style: TextStyle(color: Colors.white, fontSize: 16)),
          Text("1 hr 20 min", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSensorAndAnalysisSection() {
    final Color cardColor = _isDarkMode ? const Color(0xFF1E1E1E) : Colors.white;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // LEFT: Sensor Readings
        Expanded(
          flex: 4,
          child: Column(
            children: [
              const Text("Sensor Readings", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)),
              const SizedBox(height: 15),
              _sensorCircle("21°C", "Soil Temp", Colors.orange, Icons.thermostat),
              const SizedBox(height: 10),
              _sensorCircle("65%", "Air Humidity", Colors.blue, Icons.water_drop),
              const SizedBox(height: 10),
              _sensorCircle("7800", "LUX", Colors.yellow, Icons.wb_sunny),
              const SizedBox(height: 10),
              _sensorCircle("6.4", "Level", Colors.green, Icons.science),
            ],
          ),
        ),
        const SizedBox(width: 10),
        // RIGHT: Analysis & Reports
        Expanded(
          flex: 6,
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(25)),
            child: Column(
              children: [
                const Text("Analysis & Reports", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)),
                const SizedBox(height: 10),
                _buildChartTabs(),
                const SizedBox(height: 15),
                // The Chart Image
                Image.network('https://i.stack.imgur.com/reZ7p.png', height: 120, fit: BoxFit.contain), 
                const SizedBox(height: 15),
                _reportButton(Icons.water_drop, "Water Usage", "120 L Today", Colors.blue),
                const SizedBox(height: 10),
                _reportButton(Icons.eco, "Crop Health", "Good Condition", Colors.green),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget _buildChartTabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: ["Week", "Month", "Year"].map((tab) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: tab == "Week" ? const Color(0xFF397395) : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(tab, style: TextStyle(fontSize: 10, color: tab == "Week" ? Colors.white : Colors.black54)),
      )).toList(),
    );
  }

  Widget _sensorCircle(String val, String label, Color color, IconData icon) {
    return Container(
      width: 90,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: _isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(50),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          Text(val, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _reportButton(IconData icon, String title, String sub, Color color) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 10),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
              Text(sub, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
            ],
          )),
          const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
        ],
      ),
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
        BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Dashboard'),
        BottomNavigationBarItem(icon: Icon(Icons.settings_input_component), label: 'Controls'),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart_rounded), label: 'Reports'),
        BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'Settings'),
      ],
    );
  }
}