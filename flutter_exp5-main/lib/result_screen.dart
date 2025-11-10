import 'package:flutter/material.dart';
import 'budget_model.dart';

class ResultScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final budget = ModalRoute.of(context)!.settings.arguments as Budget;

    double remaining = budget.income - (budget.rent + budget.food + budget.transport + budget.others);
    bool isPositive = remaining >= 0;

    return Scaffold(
      appBar: AppBar(
        title: Text("Budget Result"),
        backgroundColor: Colors.amberAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Card 1 → Remaining Balance
            Card(
              elevation: 4,
              margin: EdgeInsets.all(10),
              child: ListTile(
                leading: Icon(
                  Icons.account_balance_wallet,
                  color: isPositive ? Colors.green : Colors.red,
                ),
                title: Text(
                  "Remaining Balance: ₹${remaining.toStringAsFixed(2)}",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isPositive ? Colors.green : Colors.red,
                  ),
                ),
              ),
            ),

            // Card 2 → Detailed Breakdown
            Card(
              elevation: 4,
              margin: EdgeInsets.all(10),
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Monthly Income: ₹${budget.income.toStringAsFixed(2)}"),
                    Text("Rent/EMI: ₹${budget.rent.toStringAsFixed(2)}"),
                    Text("Food Expenses: ₹${budget.food.toStringAsFixed(2)}"),
                    Text("Transport Expenses: ₹${budget.transport.toStringAsFixed(2)}"),
                    Text("Other Expenses: ₹${budget.others.toStringAsFixed(2)}"),
                    Divider(),
                    Text(
                      "Remaining Balance: ₹${remaining.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isPositive ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Card 3 → Status Message
            Card(
              elevation: 4,
              margin: EdgeInsets.all(10),
              child: ListTile(
                leading: Icon(
                  isPositive ? Icons.check_circle : Icons.warning,
                  color: isPositive ? Colors.green : Colors.red,
                ),
                title: Text(
                  isPositive
                      ? "✅ You are managing your budget well!"
                      : "⚠️ You are overspending!",
                  style: TextStyle(
                    fontSize: 16,
                    color: isPositive ? Colors.green : Colors.red,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
