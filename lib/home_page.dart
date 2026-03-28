import 'package:flutter/material.dart';
import 'control_page.dart'; 
import 'reports_screen.dart';
import 'settings.dart'; // Ensure this filename matches your settings file

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // --- 1. STATE VARIABLES ---
  int _selectedIndex = 0;
  bool _isDarkMode = false; // The single source of truth for the entire app

  // --- 2. LOGIC METHODS ---
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // This function is called from the Settings screen to update all other screens
  void _toggleTheme(bool newValue) {
    setState(() {
      _isDarkMode = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Dynamic background color based on current theme state
    final Color bgColor = _isDarkMode ? const Color(0xFF121212) : const Color(0xFFF4F7F6);

    return Scaffold(
      backgroundColor: bgColor,
      // 3. BODY (Screen Navigation)
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildDashboardHome(),             // Dashboard Home (Index 0)
          ControlScreen(isDark: _isDarkMode), // Controls (Index 1)
          ReportsScreen(isDark: _isDarkMode), // Reports (Index 2)
          SettingsScreen(                    // Settings (Index 3)
            isDark: _isDarkMode, 
            onThemeChanged: _toggleTheme,    // Passing the trigger function
          ),
        ],
      ),
      // 4. NAVIGATION BAR
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // --- 5. UI COMPONENT METHODS ---

  Widget _buildDashboardHome() {
    final Color textColor = _isDarkMode ? Colors.white : const Color(0xFF1E3A4A);
    
    return Column(
      children: [
        _buildHeader(),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
               Text(
                "Quick Stats", 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _statCard("Soil Moisture", "72%", "Optimal", Colors.blue),
                  const SizedBox(width: 12),
                  _statCard("Water Level", "85%", "Good", Colors.green),
                ],
              ),
              const SizedBox(height: 16),
              // Add more dashboard cards here
            ],
          ),
        ),
      ],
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
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("GreenValley AI", 
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          Text("Smart Irrigation Dashboard", 
            style: TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _statCard(String title, String val, String sub, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_isDarkMode ? 0.3 : 0.05), 
              blurRadius: 10
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 8),
            Text(val, style: TextStyle(
              fontSize: 22, 
              fontWeight: FontWeight.bold, 
              color: _isDarkMode ? Colors.white : Colors.black87
            )),
            Text(sub, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      backgroundColor: _isDarkMode ? const Color(0xFF0D1B23) : const Color(0xFF1E3A4A),
      type: BottomNavigationBarType.fixed,
      currentIndex: _selectedIndex, 
      onTap: _onItemTapped,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white54,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.settings_input_component), label: 'Controls'),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart_rounded), label: 'Reports'),
        BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'Settings'),
      ],
    );
  }
}