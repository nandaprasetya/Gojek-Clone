import 'package:flutter/material.dart';

class OtpLoginPage extends StatelessWidget {
  final String phoneNumber;

  const OtpLoginPage({super.key, required this.phoneNumber});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("OTP dikirim ke +62 $phoneNumber"),
      ),
    );
  }
}