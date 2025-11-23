import 'package:flutter/material.dart';
import 'data.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String food = 'Milk';
  String storage = 'Fridge';
  final temp = TextEditingController();
  String result = '';

  @override
  void dispose() {
    temp.dispose();
    super.dispose();
  }

  void compute() {
    try {
      double t = double.parse(temp.text);
      double base = getBase(food, storage);
      double days = base - (t * 0.05);
      if (days < 0.2) days = 0.2;

      setState(() {
        result = "Estimated expiry: ${days.toStringAsFixed(1)} days";
      });
    } catch (e) {
      setState(() {
        result = "Invalid temperature";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FA),
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text("Food Expiry Estimator"),
        centerTitle: true,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            margin: const EdgeInsets.all(20),
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                children: [
                  const Text("Select Food",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 5),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: DropdownButton(
                      value: food,
                      isExpanded: true,
                      underline: const SizedBox(),
                      items: const [
                        DropdownMenuItem(value: 'Milk', child: Text('Milk')),
                        DropdownMenuItem(value: 'Chicken', child: Text('Chicken')),
                        DropdownMenuItem(value: 'Bread', child: Text('Bread')),
                        DropdownMenuItem(value: 'Cheese', child: Text('Cheese')),
                        DropdownMenuItem(value: 'Fish', child: Text('Fish')),
                        DropdownMenuItem(value: 'Meat', child: Text('Meat'))
                      ],
                      onChanged: (v) => setState(() => food = v!),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text("Storage Type",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 5),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: DropdownButton(
                      value: storage,
                      isExpanded: true,
                      underline: const SizedBox(),
                      items: const [
                        DropdownMenuItem(value: 'Fridge', child: Text('Fridge')),
                        DropdownMenuItem(value: 'Room', child: Text('Room')),
                      ],
                      onChanged: (v) => setState(() => storage = v!),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text("Temperature (°C)",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 5),

                  TextField(
                    controller: temp,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "Enter temperature",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  ElevatedButton(
                    onPressed: compute,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text("Estimate", style: TextStyle(fontSize: 18)),
                  ),

                  const SizedBox(height: 20),

                  if (result.isNotEmpty)
                    Text(
                      result,
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

