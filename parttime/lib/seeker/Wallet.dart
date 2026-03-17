import 'package:flutter/material.dart';

class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  _WalletPageState createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  double walletBalance = 100.00; // Initial wallet balance

  void addMoney(double amount) {
    setState(() {
      walletBalance += amount;
    });
  }

  // void deductMoney(double amount) {
  //   setState(() {
  //     if (walletBalance >= amount) {
  //       walletBalance -= amount;
  //     } else {
  //       showDialog(
  //         context: context,
  //         builder: (context) => AlertDialog(
  //           title: Text('Insufficient Balance'),
  //           content: Text('You do not have enough balance in your wallet.'),
  //           actions: [
  //             TextButton(
  //               onPressed: () => Navigator.pop(context),
  //               child: Text('OK'),
  //             ),
  //           ],
  //         ),
  //       );
  //     }
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wallet'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Wallet Balance',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '\$${walletBalance.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 24, color: Colors.teal, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                _showAddMoneyDialog();
              },
              child: const Text('Add Money'),
            ),
            const SizedBox(height: 16),
            // ElevatedButton(
            //   onPressed: () {
            //     _showDeductMoneyDialog();
            //   },
            //   child: Text('Deduct Money'),
            // ),
          ],
        ),
      ),
    );
  }

  void _showAddMoneyDialog() {
    double amountToAdd = 0;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Money'),
        content: TextField(
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: 'Enter amount to add'),
          onChanged: (value) {
            amountToAdd = double.tryParse(value) ?? 0;
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              addMoney(amountToAdd);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  // void _showDeductMoneyDialog() {
  //   double amountToDeduct = 0;
  //   showDialog(
  //     context: context,
  //     builder: (context) => AlertDialog(
  //       title: Text('Deduct Money'),
  //       content: TextField(
  //         keyboardType: TextInputType.number,
  //         decoration: InputDecoration(hintText: 'Enter amount to deduct'),
  //         onChanged: (value) {
  //           amountToDeduct = double.tryParse(value) ?? 0;
  //         },
  //       ),
  //       actions: [
  //         TextButton(
  //           onPressed: () => Navigator.pop(context),
  //           child: Text('Cancel'),
  //         ),
  //         ElevatedButton(
  //           onPressed: () {
  //             Navigator.pop(context);
  //             deductMoney(amountToDeduct);
  //           },
  //           child: Text('Deduct'),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
