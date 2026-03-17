import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'HomeSeeker.dart';

class Wallet_payment extends StatefulWidget {
  const Wallet_payment({super.key});

  @override
  _Wallet_paymentState createState() => _Wallet_paymentState();
}

class _Wallet_paymentState extends State<Wallet_payment> {
  late Razorpay _razorpay;
  final TextEditingController _amountController = TextEditingController();
  String amount_ = '';

  @override
  void initState() {
    super.initState();
    _initializeData();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  Future<void> _initializeData() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      setState(() {
        String storedAmount = prefs.getString("amt") ?? '100';
        _amountController.text = storedAmount;
        amount_ = storedAmount.split(".")[0]; // Remove decimals if present
      });
      print("Amount from SharedPreferences or default: $amount_");
    } catch (e) {
      print("Error fetching SharedPreferences data: $e");
    }
  }


  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  Future<void> _handlePaymentSuccess(PaymentSuccessResponse response) async {
    print("Payment successful: ${response.paymentId}");
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String url = prefs.getString("url") ?? '';
      String lid = prefs.getString("lid") ?? '';

      var data = await http.post(
        Uri.parse("$url/add_to_wallet"),
        body: {
          'lid': lid,
          'Amount': amount_,
        },
      );

      var jsonData = json.decode(data.body);
      if (jsonData['status'] == 'ok') {
        print("Payment details stored successfully.");
      } else {
        print("Failed to store payment details.");
      }

      // Navigate to Home Page after payment success
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SeekerHomeone()),
      );
    } catch (e) {
      print("Error during payment success handling: $e");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SeekerHomeone()),
      );
    }
  }


  void _handlePaymentError(PaymentFailureResponse response) {
    print("Payment failed: ${response.message}");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Payment failed: ${response.message}")),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    print("External wallet selected: ${response.walletName}");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("External wallet selected: ${response.walletName}")),
    );
  }

  Future<void> _makePayment() async {
    if (_amountController.text.isEmpty || int.parse(_amountController.text) <= 0) {
      print("Invalid amount entered.");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a valid amount.")),
      );
      return;
    }

    setState(() {
      amount_ = _amountController.text;
    });

    _openCheckout();
  }


  void _openCheckout() {
    var options = {
      'key': 'rzp_test_edrzdb8Gbx5U5M',
      'amount': int.parse(amount_) * 100, // Convert to paise
      'name': 'Razorpay Demo',
      'description': 'Test Payment',
      'prefill': {'contact': '8590440219', 'email': 'notabhiavs@gmail.com'},
      'external': {'wallets': ['paytm']},
    };

    print("Opening Razorpay checkout with options: $options");
    try {
      _razorpay.open(options);
    } catch (e) {
      print('Error opening Razorpay checkout: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error opening Razorpay checkout: $e')),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Enter the Amount to Pay',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              style: const TextStyle(fontSize: 18),
              decoration: InputDecoration(
                hintText: 'Enter Amount',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.currency_rupee, color: Colors.blueAccent),
              ),
              onChanged: (value) {
                setState(() {
                  amount_ = value.isEmpty ? '100' : value;
                });
              },
            ),

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _amountController.text.isEmpty ? null : _makePayment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Pay Now',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
