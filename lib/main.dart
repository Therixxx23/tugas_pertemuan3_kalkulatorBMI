import 'package:flutter/material.dart';

void main() {
  runApp(const Kalkulator());
}

class Kalkulator extends StatelessWidget {
  const Kalkulator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator BMI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const KalkulatorScreen(),
    );
  }
}

class KalkulatorScreen extends StatefulWidget {
  const KalkulatorScreen({super.key});

  @override
  State<KalkulatorScreen> createState() => _KalkulatorScreenState();
}

class _KalkulatorScreenState extends State<KalkulatorScreen> {
  final _berat = TextEditingController();
  final _tinggi = TextEditingController();

  double? _hasil;
  String? _keterangan;
  String? _gender = "Pria";
  bool _sudahHitung = false;

  // Warna sesuai status BMI
  Color _getColor(String? status) {
    switch (status) {
      case "Kurus":
        return Colors.orangeAccent;
      case "Ideal":
        return Colors.green;
      case "Gemuk":
        return Colors.amber;
      case "Obesitas":
        return Colors.redAccent;
      default:
        return Colors.blueGrey;
    }
  }

  // Ikon sesuai status BMI
  IconData _getIcon(String? status) {
    switch (status) {
      case "Kurus":
        return Icons.sentiment_dissatisfied;
      case "Ideal":
        return Icons.sentiment_satisfied_alt;
      case "Gemuk":
        return Icons.sentiment_neutral;
      case "Obesitas":
        return Icons.sentiment_very_dissatisfied;
      default:
        return Icons.info_outline;
    }
  }

  // Fungsi hitung BMI
  void hitungBMI() {
    final double weight = double.tryParse(_berat.text) ?? 0;
    final double height = double.tryParse(_tinggi.text) ?? 0;

    setState(() {
      _sudahHitung = true;

      if (weight > 0 && height > 0) {
        final double heightinM = height / 100;
        final double bmi = weight / (heightinM * heightinM);
        _hasil = bmi;

        if (_gender == "Pria") {
          if (bmi < 18.5) {
            _keterangan = "Kurus";
          } else if (bmi < 25) {
            _keterangan = "Ideal";
          } else if (bmi < 30) {
            _keterangan = "Gemuk";
          } else {
            _keterangan = "Obesitas";
          }
        } else {
          if (bmi < 18.0) {
            _keterangan = "Kurus";
          } else if (bmi < 24) {
            _keterangan = "Ideal";
          } else if (bmi < 29) {
            _keterangan = "Gemuk";
          } else {
            _keterangan = "Obesitas";
          }
        }
      } else {
        _hasil = null;
        _keterangan = "Masukan Data Yang Valid";
      }
    });
  }

  // Fungsi reset data
  void resetData() {
    setState(() {
      _berat.clear();
      _tinggi.clear();
      _hasil = null;
      _keterangan = null;
      _gender = "Pria";
      _sudahHitung = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF74ABE2), Color(0xFF5563DE)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 15),
                const Text(
                  "Kalkulator BMI",
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                const SizedBox(height: 25),

                // Input berat
                TextField(
                  controller: _berat,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white24,
                    labelText: 'Berat Badan (Kg)',
                    labelStyle: TextStyle(color: Colors.white),
                    prefixIcon: Icon(Icons.monitor_weight, color: Colors.white),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                // Input tinggi
                TextField(
                  controller: _tinggi,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white24,
                    labelText: 'Tinggi Badan (cm)',
                    labelStyle: TextStyle(color: Colors.white),
                    prefixIcon: Icon(Icons.height, color: Colors.white),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // Pilihan jenis kelamin
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Jenis Kelamin:",
                          style: TextStyle(color: Colors.white)),
                      const SizedBox(width: 10),
                      Row(
                        children: [
                          Radio<String>(
                            value: "Pria",
                            groupValue: _gender,
                            onChanged: (value) {
                              setState(() {
                                _gender = value;
                              });
                            },
                          ),
                          const Text("Pria", style: TextStyle(color: Colors.white)),
                          Radio<String>(
                            value: "Wanita",
                            groupValue: _gender,
                            onChanged: (value) {
                              setState(() {
                                _gender = value;
                              });
                            },
                          ),
                          const Text("Wanita",
                              style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Tombol hitung dan reset
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: hitungBMI,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.blue[800],
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 15),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                      ),
                      child: const Text(
                        'Hitung BMI',
                        style:
                            TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton(
                      onPressed: resetData,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 15),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                      ),
                      child: const Text(
                        'Reset',
                        style:
                            TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Hasil BMI
                if (_sudahHitung)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: _getColor(_keterangan).withOpacity(0.9),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            offset: const Offset(0, 4))
                      ],
                    ),
                    child: Column(
                      children: [
                        Icon(_getIcon(_keterangan),
                            size: 60, color: Colors.white),
                        const SizedBox(height: 10),
                        Text(
                          _hasil != null
                              ? "BMI: ${_hasil!.toStringAsFixed(1)}"
                              : "--",
                          style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _keterangan ?? 'Masukan Data',
                          style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Colors.white),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Jenis Kelamin: ${_gender ?? '-'}",
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
