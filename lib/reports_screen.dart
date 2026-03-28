import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ReportsScreen extends StatelessWidget {
  final bool isDark; // Recieve theme state

  const ReportsScreen({super.key, this.isDark = false});

  @override
  Widget build(BuildContext context) {
    // Dynamic Colors
    final Color bgColor = isDark ? const Color(0xFF121212) : const Color(0xFFF4F7F6);
    final Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color textColor = isDark ? Colors.white : const Color(0xFF1E3A4A);
    final Color subTextColor = isDark ? Colors.white70 : Colors.grey;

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
                    _buildLiveStatusCard(cardColor, textColor, subTextColor),
                    const SizedBox(height: 20),
                    Text(
                      "Analytical Trends", 
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
                    ),
                    const SizedBox(height: 12),
                    _buildChartCard("Soil Moisture History (%)", _moistureChartData(), cardColor),
                    const SizedBox(height: 16),
                    _buildChartCard("Water Consumption (Liters)", _waterUsageChartData(), cardColor),
                    const SizedBox(height: 20),
                    _buildSummaryTable(), // Summary table stays dark theme by design
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 1. Header
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 60),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark 
            ? [const Color(0xFF0D1B23), const Color(0xFF1E3A4A)]
            : [const Color(0xFF1E3A4A), const Color(0xFF397395)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Analytics & Reports", 
            style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
          Text("Real-time sensor data insights", 
            style: TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }

  // 2. Real-time Status Card
  Widget _buildLiveStatusCard(Color cardColor, Color textColor, Color subTextColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05), 
            blurRadius: 10
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Live System Health", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textColor)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: const Row(
                  children: [
                    CircleAvatar(backgroundColor: Colors.green, radius: 4),
                    SizedBox(width: 6),
                    Text("ONLINE", style: TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              )
            ],
          ),
          Divider(height: 30, color: isDark ? Colors.white10 : Colors.black12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _statusIndicator("Signal", "98%", Icons.wifi, Colors.blue, textColor, subTextColor),
              _statusIndicator("Battery", "84%", Icons.battery_charging_full, Colors.green, textColor, subTextColor),
              _statusIndicator("Uptime", "14d", Icons.timer, Colors.orange, textColor, subTextColor),
            ],
          )
        ],
      ),
    );
  }

  Widget _statusIndicator(String label, String value, IconData icon, Color color, Color textColor, Color subTextColor) {
    return Column(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: textColor)),
        Text(label, style: TextStyle(color: subTextColor, fontSize: 10)),
      ],
    );
  }

  // 3. Generic Chart Container
  Widget _buildChartCard(String title, Widget chart, Color cardColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 20),
          SizedBox(height: 200, child: chart),
        ],
      ),
    );
  }

  // 4. Summary Table
  Widget _buildSummaryTable() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0D1B23) : const Color(0xFF1E3A4A), 
        borderRadius: BorderRadius.circular(20)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Weekly Averages", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          _tableRow("Avg. Soil Moisture", "68.5%"),
          _tableRow("Total Water Used", "840 Liters"),
          _tableRow("Sunlight Exposure", "8.2 hrs/day"),
        ],
      ),
    );
  }

  Widget _tableRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // --- CHART DATA ---

  Widget _moistureChartData() {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: [const FlSpot(0, 3), const FlSpot(2, 4.5), const FlSpot(4, 3.2), const FlSpot(6, 5), const FlSpot(8, 4)],
            isCurved: true,
            color: Colors.blue,
            barWidth: 4,
            belowBarData: BarAreaData(show: true, color: Colors.blue.withOpacity(0.1)),
          ),
        ],
      ),
    );
  }

  Widget _waterUsageChartData() {
    return BarChart(
      BarChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        barGroups: [
          BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 8, color: Colors.green, width: 15)]),
          BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 10, color: Colors.green, width: 15)]),
          BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 14, color: Colors.green, width: 15)]),
          BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 15, color: Colors.green, width: 15)]),
          BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 13, color: Colors.green, width: 15)]),
        ],
      ),
    );
  }
}