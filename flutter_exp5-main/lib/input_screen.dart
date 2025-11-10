import 'package:flutter/material.dart';
import 'budget_model.dart';

class InputScreen extends StatefulWidget {
  @override
  _InputScreenState createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _formKey = GlobalKey<FormState>();

  final incomeController = TextEditingController();
  final rentController = TextEditingController();
  final foodController = TextEditingController();
  final transportController = TextEditingController();
  final othersController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Budget Form"),
        backgroundColor: Colors.amberAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Income
                TextFormField(
                  controller: incomeController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Enter your monthly income",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter your monthly income!!";
                    }
                    final numValue = double.tryParse(value);
                    if (numValue == null || numValue <= 0) {
                      return "Income must be a valid positive number";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Rent
                TextFormField(
                  controller: rentController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Rent/EMI",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Rent/EMI";
                    }
                    if (double.tryParse(value) == null) {
                      return "Enter a valid number";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Food
                TextFormField(
                  controller: foodController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Food Expenses",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Food Expenses";
                    }
                    if (double.tryParse(value) == null) {
                      return "Enter a valid number";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Transport
                TextFormField(
                  controller: transportController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Transport Expenses",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Transport Expenses";
                    }
                    if (double.tryParse(value) == null) {
                      return "Enter a valid number";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Others
                TextFormField(
                  controller: othersController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Other Expenses",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Other Expenses";
                    }
                    if (double.tryParse(value) == null) {
                      return "Enter a valid number";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 30),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
                  child: Text("Show Result"),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final budget = Budget(
                        income: double.parse(incomeController.text),
                        rent: double.parse(rentController.text),
                        food: double.parse(foodController.text),
                        transport: double.parse(transportController.text),
                        others: double.parse(othersController.text),
                      );

                      Navigator.pushNamed(
                        context,
                        '/result',
                        arguments: budget,
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
