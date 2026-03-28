import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  final bool isDark;
  final Function(bool) onThemeChanged;

  const SettingsScreen({
    super.key, 
    required this.isDark, 
    required this.onThemeChanged
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _ecoMode = true;

  @override
  Widget build(BuildContext context) {
    // --- Dynamic Color Palette ---
    final Color bgColor = widget.isDark ? const Color(0xFF121212) : const Color(0xFFF4F7F6);
    final Color cardColor = widget.isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color textColor = widget.isDark ? Colors.white : const Color(0xFF1E3A4A);
    final Color subTextColor = widget.isDark ? Colors.white70 : Colors.grey;
    final Color sectionTitleColor = widget.isDark ? Colors.white38 : Colors.blueGrey;

    return Scaffold(
      backgroundColor: bgColor,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -30),
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                children: [
                  _buildProfileCard(cardColor, textColor, subTextColor),
                  const SizedBox(height: 24),
                  _buildSectionTitle("General Settings", sectionTitleColor),
                  _buildSettingTile(
                    cardColor: cardColor,
                    textColor: textColor,
                    icon: Icons.notifications_active_outlined,
                    title: "Push Notifications",
                    trailing: Switch(
                      value: _pushNotifications,
                      activeColor: const Color(0xFF397395),
                      onChanged: (val) => setState(() => _pushNotifications = val),
                    ),
                  ),
                  _buildSettingTile(
                    cardColor: cardColor,
                    textColor: textColor,
                    icon: Icons.dark_mode_outlined,
                    title: "Dark Mode",
                    trailing: Switch(
                      value: widget.isDark,
                      activeColor: const Color(0xFF397395),
                      onChanged: (val) {
                        widget.onThemeChanged(val); // Triggers rebuild in Home Page
                      },
                    ),
                  ),
                  _buildSettingTile(
                    cardColor: cardColor,
                    textColor: textColor,
                    icon: Icons.eco_outlined,
                    title: "Eco-Saving Mode",
                    subtitle: "Optimize water usage",
                    trailing: Switch(
                      value: _ecoMode,
                      activeColor: const Color(0xFF4CAF50),
                      onChanged: (val) => setState(() => _ecoMode = val),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildSectionTitle("Account & Support", sectionTitleColor),
                  _buildSettingTile(
                    cardColor: cardColor,
                    textColor: textColor,
                    icon: Icons.person_outline,
                    title: "Account Details",
                    onTap: () {},
                  ),
                  _buildSettingTile(
                    cardColor: cardColor,
                    textColor: textColor,
                    icon: Icons.help_outline,
                    title: "Help Center",
                    onTap: () {},
                  ),
                  _buildSettingTile(
                    cardColor: cardColor,
                    textColor: textColor,
                    icon: Icons.info_outline,
                    title: "App Version",
                    subtitle: "v2.0.4 - 2026 Stable",
                  ),
                  const SizedBox(height: 20),
                  _buildLogoutButton(),
                  const SizedBox(height: 40),
                ],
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
            ? [const Color(0xFF0D1B23), const Color(0xFF1B3A24)]
            : [const Color(0xFF1E3A4A), const Color(0xFF2D5A75)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Settings", 
            style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
          Text("Manage your preferences and profile", 
            style: TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildProfileCard(Color cardColor, Color textColor, Color subTextColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(widget.isDark ? 0.3 : 0.05), 
            blurRadius: 10
          )
        ],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 35,
            backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=agriuser'),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Alex Johnson", 
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: textColor)),
                Text("Owner - Green Valley Farm", 
                  style: TextStyle(color: subTextColor, fontSize: 14)),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.edit_outlined, color: widget.isDark ? Colors.blueAccent : const Color(0xFF397395)),
          )
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 12),
      child: Text(title, 
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color)),
    );
  }

  Widget _buildSettingTile({
    required IconData icon, 
    required String title, 
    required Color cardColor,
    required Color textColor,
    String? subtitle, 
    Widget? trailing, 
    VoidCallback? onTap
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: widget.isDark ? Colors.blueGrey[200] : const Color(0xFF1E3A4A)),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.w500, color: textColor)),
        subtitle: subtitle != null ? Text(subtitle, style: TextStyle(fontSize: 12, color: widget.isDark ? Colors.white60 : Colors.black54)) : null,
        trailing: trailing ?? const Icon(Icons.chevron_right, color: Colors.grey),
      ),
    );
  }

  Widget _buildLogoutButton() {
    return TextButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.logout, color: Colors.redAccent),
      label: const Text("Log Out", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}