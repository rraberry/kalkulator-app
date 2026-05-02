import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: KalkulatorPage(),
    );
  }
}

class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  State<KalkulatorPage> createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  TextEditingController angka1Controller = TextEditingController();
  TextEditingController angka2Controller = TextEditingController();

  String operator = "+";
  String hasil = "";

  void hitung() {
    double? a = double.tryParse(angka1Controller.text);
    double? b = double.tryParse(angka2Controller.text);

    setState(() {
      if (a == null || b == null) {
        hasil = "Input harus angka!";
      } else {
        switch (operator) {
          case "+":
            hasil = "Hasil: ${a + b}";
            break;
          case "-":
            hasil = "Hasil: ${a - b}";
            break;
          case "*":
            hasil = "Hasil: ${a * b}";
            break;
          case "/":
            if (b == 0) {
              hasil = "Tidak bisa dibagi 0!";
            } else {
              hasil = "Hasil: ${a / b}";
            }
            break;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F5),
      appBar: AppBar(
        title: const Text("Kalkulator Sederhana"),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: angka1Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Angka pertama",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: angka2Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Angka kedua",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 15),

            DropdownButton<String>(
              value: operator,
              isExpanded: true,
              items: ["+", "-", "*", "/"].map((op) {
                return DropdownMenuItem(
                  value: op,
                  child: Text(op),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  operator = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: hitung,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              child: const Text("Hitung"),
            ),

            const SizedBox(height: 30),

            Text(
              hasil,
              style: const TextStyle(
                fontSize: 20,
                color: Colors.pink,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}