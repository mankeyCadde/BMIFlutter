import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController weightController = TextEditingController();
  TextEditingController heightController = TextEditingController();

  double bmi = 0;

  void calculatorBMI() {
    double weight = double.parse(weightController.text);
    double height = double.parse(heightController.text);

    height = height / 100;
    setState(() {
      bmi = weight / (height * height);
    });
  }

  //Reset Function
  void resetFields() {
    weightController.clear();
    heightController.clear();
    setState(() {
      bmi = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),
      appBar: AppBar(
        title: Text("BMI Calculator", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 163, 40, 40),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              decoration: InputDecoration(hintText: "Enter Your Weight in Kg",
              prefixIcon: Icon(Icons.monitor_weight),
              filled: true,
              fillColor: Colors.grey[200],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              ),
              
            ),
            const SizedBox(height: 20),

            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              decoration: InputDecoration(hintText: "Enter Your Height in cm"),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                calculatorBMI();
              },
              
              child: Text("Calculate BMI"),
            ),

            ElevatedButton(
              onPressed: () {
                resetFields();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
              child: Text("Reset"),
            ),
            const SizedBox(height: 20),

            Text(
              'your BMI is ${bmi.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 30),
            ),
          ],
        ),
      ),
    );
  }
}
