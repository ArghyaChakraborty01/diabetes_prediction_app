import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  final void Function(bool) onThemeChanged;
  final ThemeMode themeMode;

  const HomePage({
    super.key,
    required this.onThemeChanged,
    required this.themeMode,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController glucoseCtrl = TextEditingController();
  final TextEditingController bpCtrl = TextEditingController();
  final TextEditingController skinCtrl = TextEditingController();
  final TextEditingController insulinCtrl = TextEditingController();
  final TextEditingController bmiCtrl = TextEditingController();
  final TextEditingController dpfCtrl = TextEditingController();
  final TextEditingController ageCtrl = TextEditingController();

  String predictionResult = "";

  void _predict() {
    setState(() {
      predictionResult =
      "Based on input → Risk: ${(int.tryParse(glucoseCtrl.text) ?? 0) > 120 ? "High" : "Low"}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Diabetes Prediction",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.teal],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue, Colors.teal],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 40, color: Colors.blue),
                  ),
                  SizedBox(height: 10),
                  Text("Menu",
                      style: TextStyle(color: Colors.white, fontSize: 22)),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Colors.blue),
              title: const Text("Home"),
              onTap: () => Navigator.pushReplacementNamed(context, '/'),
            ),
            ListTile(
              leading: const Icon(Icons.history, color: Colors.blue),
              title: const Text("History"),
              onTap: () => Navigator.pushNamed(context, '/history'),
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.blue),
              title: const Text("Profile"),
              onTap: () => Navigator.pushNamed(context, '/profile'),
            ),
            ListTile(
              leading: const Icon(Icons.lock, color: Colors.blue),
              title: const Text("Change Password"),
              onTap: () => Navigator.pushNamed(context, '/change_password'),
            ),
            SwitchListTile(
              secondary: const Icon(Icons.brightness_6, color: Colors.blue),
              title: const Text("Dark Mode"),
              value: widget.themeMode == ThemeMode.dark,
              onChanged: widget.onThemeChanged,
            ),
            // ListTile(
            //   title: const Text("Image Prediction"),
            //   onTap: () {
            //     Navigator.pushNamed(context, '/image_prediction');
            //   },
            // ),

            ListTile(
              title: const Text("Logout"),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/login');
              },
            ),
          ],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blue.shade50,
              Colors.teal.shade50,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                elevation: 6,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _buildInput("Glucose", glucoseCtrl),
                      _buildInput("Blood Pressure", bpCtrl),
                      _buildInput("Skin Thickness", skinCtrl),
                      _buildInput("Insulin", insulinCtrl),
                      _buildInput("BMI", bmiCtrl),
                      _buildInput("Diabetes Pedigree Function", dpfCtrl),
                      _buildInput("Age", ageCtrl),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          elevation: 4,
                        ),
                        onPressed: _predict,
                        child: const Text(
                          "Predict",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              if (predictionResult.isNotEmpty)
                Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 6,
                  color: predictionResult.contains("High")
                      ? Colors.red.shade100
                      : Colors.green.shade100,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      predictionResult,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: predictionResult.contains("High")
                            ? Colors.red.shade700
                            : Colors.green.shade700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.teal, width: 2),
          ),
        ),
        keyboardType: TextInputType.number,
      ),
    );
  }
}
