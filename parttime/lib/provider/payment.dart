import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';

import '../homedemo.dart';

class UserPaymentScreenPage extends StatefulWidget {
  const UserPaymentScreenPage({super.key});

  @override
  _UserPaymentScreenPageState createState() => _UserPaymentScreenPageState();
}

class _UserPaymentScreenPageState extends State<UserPaymentScreenPage> {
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
      String storedAmount = prefs.getString("amt") ?? '';
      setState(() {
        _amountController.text = storedAmount;
        amount_ = storedAmount.trim();
      });
      print("Amount from SharedPreferences: $amount_");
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
      String vid = prefs.getString("vid") ?? '';

      var data = await http.post(
        Uri.parse("$url/sendpayment"),
        body: {'lid': lid,'vid': vid, 'amount': amount_},
      );



      var jsonData = json.decode(data.body);
      if (jsonData['status'] == 'ok') {
        print("Payment status updated successfully.");
      } else {
        print("Payment failed or exceeded needed amount.");
      }
      _navigateToHome();
    } catch (e) {
      print("Error during payment success handling: $e");
      _navigateToHome();
    }
  }

  void _navigateToHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
    );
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
    if (_amountController.text.trim().isEmpty) {
      Fluttertoast.showToast(
        msg: "Please enter an amount to continue.",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        backgroundColor: Colors.orange,
        textColor: Colors.white,
      );
      return;
    }

    setState(() {
      amount_ = _amountController.text.trim();
    });

    try {
      int amountInPaise = int.parse(amount_) * 100;
      _openCheckout(amountInPaise);
    } catch (e) {
      print("Invalid amount entered: $e");
      Fluttertoast.showToast(
        msg: "Invalid amount. Please enter a valid number.",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    }
  }

  void _openCheckout(int amountInPaise) {
    try {
      var options = {
        'key': 'rzp_test_edrzdb8Gbx5U5M',
        'amount': amountInPaise,
        'name': 'Razorpay Demo',
        'description': 'Test Payment',
        'prefill': {'contact': '8086401378', 'email': 'adilsurendran963@gmail.com'},
        'external': {'wallets': ['paytm']},
      };

      print("Opening Razorpay checkout with options: $options");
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
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Enter the Amount to Pay',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Enter Amount',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.currency_rupee, color: Colors.blueAccent),
              ),
              onChanged: (value) {
                setState(() {
                  amount_ = value.trim();
                });
              },
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _makePayment,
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
