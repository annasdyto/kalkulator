import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(home: FlutterCalculator(), debugShowCheckedModeBanner: false),
  );
}

class FlutterCalculator extends StatefulWidget {
  @override
  _FlutterCalculatorState createState() => _FlutterCalculatorState();
}

class _FlutterCalculatorState extends State<FlutterCalculator> {
  final angka1Controller = TextEditingController();
  final angka2Controller = TextEditingController();
  double? hasil;
  String operasi = "";

  void hitung(String op) {
    final num1 = double.tryParse(angka1Controller.text);
    final num2 = double.tryParse(angka2Controller.text);

    if (num1 == null || num2 == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Masukkan angka yang valid')));
      return;
    }

    double result;
    switch (op) {
      case "tambah":
        result = num1 + num2;
        break;
      case "kurang":
        result = num1 - num2;
        break;
      case "kali":
        result = num1 * num2;
        break;
      case "bagi":
        if (num2 == 0) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Tidak bisa membagi dengan nol!')),
          );
          return;
        }
        result = num1 / num2;
        break;
      default:
        return;
    }

    setState(() {
      hasil = result;
      operasi = op;
    });
  }

  void reset() {
    angka1Controller.clear();
    angka2Controller.clear();
    setState(() {
      hasil = null;
      operasi = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Kalkulator Flutter - setState")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: angka1Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Input angka pertama"),
            ),
            SizedBox(height: 12),
            TextField(
              controller: angka2Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Input angka kedua"),
            ),
            SizedBox(height: 20),

            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => hitung("tambah"),
                  child: Text("+ Tambah"),
                ),
                ElevatedButton(
                  onPressed: () => hitung("kurang"),
                  child: Text("- Kurang"),
                ),
                ElevatedButton(
                  onPressed: () => hitung("kali"),
                  child: Text("× Kali"),
                ),
                ElevatedButton(
                  onPressed: () => hitung("bagi"),
                  child: Text("÷ Bagi"),
                ),
              ],
            ),

            SizedBox(height: 25),

            if (hasil != null)
              Column(
                children: [
                  Text("Hasil:", style: TextStyle(fontSize: 18)),
                  Text(
                    hasil!.toStringAsFixed(2),
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                ],
              ),

            Spacer(),
            ElevatedButton(onPressed: reset, child: Text("Reset")),
          ],
        ),
      ),
    );
  }
}
