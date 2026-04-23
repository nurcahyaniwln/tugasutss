import 'package:flutter/material.dart';

class AddDrinkPage extends StatelessWidget {
  const AddDrinkPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black54), 
          onPressed: () => Navigator.pop(context)
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15, top: 10, bottom: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF8E8E8E), 
                borderRadius: BorderRadius.circular(10)
              ),
              child: const Center(
                child: Text("Simpan", style: TextStyle(color: Colors.white, fontSize: 14))
              ),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [
            const SizedBox(height: 10),
            _buildCard(
              child: Column(
                children: [
                  const Text("Berapa gelas yang kamu minum?", style: TextStyle(color: Colors.black54)),
                  const SizedBox(height: 20),
                  const Text("2", style: TextStyle(fontSize: 50, fontWeight: FontWeight.w300)),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildCounterSide("-", true),
                      const SizedBox(width: 1),
                      _buildCounterSide("+", false),
                    ],
                  ),
                  const SizedBox(height: 15),
                  const Text("(Tap atau geser untuk mengatur)", style: TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Ukuran gelas:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)),
                  const SizedBox(height: 15),
                  _buildRadio("Kecil    (200 ml)", false),
                  _buildRadio("Sedang  (250 ml)", true),
                  _buildRadio("Besar    (350 ml)", false),
                  _buildRadio("Botol     (600 ml)", false),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: const Color(0xFFF9F9F9), borderRadius: BorderRadius.circular(20)),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [Icon(Icons.calendar_month, size: 18), SizedBox(width: 8), Text("12 Maret 2026")]),
                  Row(children: [Icon(Icons.access_time, size: 18), SizedBox(width: 8), Text("22.00")]),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _buildCard(
              child: Column(
                children: [
                  const Text("Catatan (Opsional)", style: TextStyle(fontSize: 11, color: Colors.grey)),
                  const SizedBox(height: 5),
                  const Text("Contoh: \"Abis makan siang\"", style: TextStyle(fontStyle: FontStyle.italic, color: Colors.black54)),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8E8E8E), 
                      shape: const StadiumBorder(), 
                      elevation: 0
                    ),
                    child: const Text("Simpan Catatan", style: TextStyle(color: Colors.white, fontSize: 12)),
                  )
                ],
              ),
            ),
            // JARAK TAMBAHAN DI SINI
            const SizedBox(height: 40), 
          ],
        ),
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(color: const Color(0xFFF9F9F9), borderRadius: BorderRadius.circular(35)),
      child: child,
    );
  }

  Widget _buildCounterSide(String label, bool left) {
    return Container(
      width: 75, height: 50,
      decoration: BoxDecoration(
        color: const Color(0xFFE0E0E0),
        borderRadius: left ? const BorderRadius.horizontal(left: Radius.circular(12)) : const BorderRadius.horizontal(right: Radius.circular(12)),
      ),
      child: Center(child: Text(label, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w300))),
    );
  }

  Widget _buildRadio(String text, bool active) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(active ? Icons.radio_button_checked : Icons.radio_button_off, color: active ? Colors.black87 : Colors.grey, size: 22),
          const SizedBox(width: 12),
          Text(text, style: TextStyle(color: active ? Colors.black87 : Colors.grey, fontWeight: active ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}