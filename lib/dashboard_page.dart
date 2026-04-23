import 'package:flutter/material.dart';
import 'add_drink_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.black54),
        title: const Text("Selamat Malam, User!", style: TextStyle(color: Colors.black87, fontSize: 16)),
        centerTitle: true,
        actions: const [Icon(Icons.person_outline, color: Colors.black54), SizedBox(width: 15)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Progress Card
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: const Color(0xFFEDF4FF),
                borderRadius: BorderRadius.circular(35),
              ),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.water_drop, color: Colors.blue, size: 20),
                      SizedBox(width: 8),
                      Text("Progres minum hari ini", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 15),
                  const Text("6 dari 8 gelas . 80%", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 20),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: const LinearProgressIndicator(
                      value: 0.8,
                      minHeight: 12,
                      backgroundColor: Color(0xFFD9E7FF),
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.track_changes, color: Colors.redAccent, size: 18),
                      SizedBox(width: 8),
                      Text("2 gelas lagi sampai target", style: TextStyle(color: Colors.redAccent, fontSize: 13)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  Icon(Icons.access_time, size: 18, color: Colors.grey),
                  SizedBox(width: 8),
                  const Text("Jadwal:", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 10),
            
            // DAFTAR JADWAL YANG DIPERBANYAK (Sesuai Screenshot)
            _buildScheduleItem("07:00 — 1 gelas", "Selesai", Colors.green, Icons.check_box),
            _buildScheduleItem("08:30 — 1 gelas", "Selesai", Colors.green, Icons.check_box),
            _buildScheduleItem("10:00 — 1 gelas", "Selesai", Colors.green, Icons.check_box),
            _buildScheduleItem("12:00 — 1 gelas", "Selesai", Colors.green, Icons.check_box),
            _buildScheduleItem("14:00 — 1 gelas", "Selesai", Colors.green, Icons.check_box),
            _buildScheduleItem("16:30 — 1 gelas", "Selesai", Colors.green, Icons.check_box),
            _buildScheduleItem("19:00 — 1 gelas", "Sekarang", Colors.orange, Icons.warning_amber_rounded),
            _buildScheduleItem("21:00 — 1 gelas", "Belum", Colors.grey, Icons.check_box_outline_blank),
            _buildScheduleItem("22:30 — 1 gelas", "Belum", Colors.grey, Icons.check_box_outline_blank),
            
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AddDrinkPage())),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6D5D5D),
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 15),
                elevation: 0,
              ),
              child: const Text("+ Tambah minum", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 30),
            _buildFooterInfo(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleItem(String label, String status, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black12, width: 0.5))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54, fontSize: 14)),
          Row(
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(width: 5),
              Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooterInfo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFFF9F9F9), borderRadius: BorderRadius.circular(25)),
      child: const Column(
        children: [
          Row(children: [Icon(Icons.local_fire_department, color: Colors.orange, size: 20), SizedBox(width: 12), Text("Streak 3 hari berturut-turut", style: TextStyle(fontSize: 13))]),
          SizedBox(height: 12),
          Row(children: [Icon(Icons.bar_chart, color: Colors.blue, size: 20), SizedBox(width: 12), Text("Rata-rata 6.2 gelas/hari (minggu ini)", style: TextStyle(fontSize: 13))]),
        ],
      ),
    );
  }
}