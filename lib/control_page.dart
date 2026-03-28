import 'package:flutter/material.dart';

class ControlScreen extends StatefulWidget {
  final bool isDark; 
  
  const ControlScreen({super.key, required this.isDark}); // Required for synchronization

  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

class _ControlScreenState extends State<ControlScreen> {
  // Device States
  bool isWaterPumpOn = false;
  bool isAutoMode = true;
  bool isVentilationOn = true;
  double lightIntensity = 60.0;

  @override
  Widget build(BuildContext context) {
    // --- Dynamic Color Palette ---
    final Color bgColor = widget.isDark ? const Color(0xFF121212) : const Color(0xFFF4F7F6);
    final Color cardColor = widget.isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color textColor = widget.isDark ? Colors.white : const Color(0xFF1E3A4A);
    final Color subTextColor = widget.isDark ? Colors.white70 : Colors.grey;
    final Color accentColor = widget.isDark ? const Color(0xFF67B0D1) : const Color(0xFF397395);

    return Scaffold(
      backgroundColor: bgColor,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -30),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    _buildModeSelector(cardColor, textColor),
                    const SizedBox(height: 20),
                    Text(
                      "Device Controls",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildControlGrid(cardColor, textColor),
                    const SizedBox(height: 20),
                    _buildIntensitySlider(cardColor, textColor),
                    const SizedBox(height: 20),
                    _buildScheduleCard(widget.isDark), // Now passes theme state
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 60),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: widget.isDark 
            ? [const Color(0xFF0D1B23), const Color(0xFF1A2E35)] 
            : [const Color(0xFF1E3A4A), const Color(0xFF397395)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "System Controls",
            style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
          ),
          Text(
            "Manual Overrides & Scheduling",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildModeSelector(Color cardColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(widget.isDark ? 0.3 : 0.05),
            blurRadius: 10,
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                Icons.settings_suggest, 
                color: isAutoMode ? Colors.blue : Colors.grey,
              ),
              const SizedBox(width: 12),
              Text(
                "Smart Automation Mode",
                style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
              ),
            ],
          ),
          Switch(
            value: isAutoMode,
            activeColor: Colors.blue,
            onChanged: (val) => setState(() => isAutoMode = val),
          )
        ],
      ),
    );
  }

  Widget _buildControlGrid(Color cardColor, Color textColor) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 1.1,
      children: [
        _controlTile(
          "Water Pump",
          Icons.water_drop,
          isWaterPumpOn,
          const Color(0xFF2196F3),
          cardColor,
          textColor,
          (val) => setState(() => isWaterPumpOn = val),
        ),
        _controlTile(
          "Ventilation",
          Icons.air,
          isVentilationOn,
          const Color(0xFF4CAF50),
          cardColor,
          textColor,
          (val) => setState(() => isVentilationOn = val),
        ),
      ],
    );
  }

  Widget _controlTile(
    String title,
    IconData icon,
    bool status,
    Color color,
    Color cardColor,
    Color textColor,
    Function(bool) onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: textColor),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                status ? "ON" : "OFF",
                style: TextStyle(
                  color: status ? color : Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Transform.scale(
                scale: 0.8,
                child: Switch(
                  value: status,
                  activeColor: color,
                  onChanged: onChanged,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildIntensitySlider(Color cardColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Artificial Sunlight Intensity",
            style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.light_mode, size: 18, color: Colors.orange),
              Expanded(
                child: Slider(
                  value: lightIntensity,
                  min: 0,
                  max: 100,
                  activeColor: Colors.orange,
                  inactiveColor: widget.isDark ? Colors.white10 : Colors.black12,
                  onChanged: (val) => setState(() => lightIntensity = val),
                ),
              ),
              Text(
                "${lightIntensity.toInt()}%",
                style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildScheduleCard(bool isDark) {
    final Color scheduleBg = isDark ? const Color(0xFF1A2E35) : const Color(0xFF1E3A4A);
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: scheduleBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Active Schedules",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              Icon(Icons.add_circle_outline, color: Colors.white70),
            ],
          ),
          const Divider(color: Colors.white24, height: 25),
          _scheduleItem("Morning Mist", "06:00 AM", true),
          _scheduleItem("Daily Nutrients", "08:30 PM", false),
        ],
      ),
    );
  }

  Widget _scheduleItem(String name, String time, bool active) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(color: Colors.white, fontSize: 14)),
              Text(time, style: const TextStyle(color: Colors.white60, fontSize: 12)),
            ],
          ),
          Icon(
            active ? Icons.check_circle : Icons.circle_outlined,
            color: active ? Colors.green : Colors.white38,
          ),
        ],
      ),
    );
  }
}