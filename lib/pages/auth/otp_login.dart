import 'dart:async';
import 'package:flutter/material.dart';

class OtpLoginPage extends StatefulWidget {
  final String phoneNumber;

  const OtpLoginPage({super.key, required this.phoneNumber});

  @override
  State<OtpLoginPage> createState() => _OtpLoginPageState();
}

class _OtpLoginPageState extends State<OtpLoginPage> {
  final List<TextEditingController> controllers =
      List.generate(4, (index) => TextEditingController());

  final List<FocusNode> focusNodes =
      List.generate(4, (index) => FocusNode());

  int seconds = 30;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      if (seconds == 0) {
        setState(() {
          seconds = 30;
        });
        clearOtp();
      } else {
        setState(() {
          seconds--;
        });
      }
    });
  }

  void clearOtp() {
    for (var c in controllers) {
      c.clear();
    }
    FocusScope.of(context).requestFocus(focusNodes[0]);
  }

  String formatTime(int seconds) {
    int m = seconds ~/ 60;
    int s = seconds % 60;
    return "$m:${s.toString().padLeft(2, '0')}";
  }

  String maskPhone(String phone) {
    if (phone.length < 6) return phone;
    String start = phone.substring(0, 3);
    String end = phone.substring(phone.length - 3);
    return "$start****$end";
  }

  void checkOtpComplete() {
    String otp = controllers.map((c) => c.text).join();

    if (otp.length == 4) {
      if (otp == "1234") {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SuccessPage(),
          ),
        );
      } else {
        clearOtp();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("OTP salah, coba lagi")),
        );
      }
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    for (var c in controllers) {
      c.dispose();
    }
    for (var f in focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Icon(Icons.arrow_back, color: Colors.black),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Cek WhatsApp, ya",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "Kode-nya kami kirim ke +62 ${maskPhone(widget.phoneNumber)}",
              style: TextStyle(color: Colors.grey[600]),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text("OTP", style: TextStyle(fontWeight: FontWeight.w600)),
                Text(" *", style: TextStyle(color: Colors.red)),
              ],
            ),
            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: List.generate(4, (index) {
                    return Container(
                      width: 50,
                      margin: EdgeInsets.only(right: 10),
                      child: TextField(
                        controller: controllers[index],
                        focusNode: focusNodes[index],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        decoration: InputDecoration(
                          counterText: "",
                          enabledBorder: UnderlineInputBorder(),
                          focusedBorder: UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.green, width: 2),
                          ),
                        ),
                        onChanged: (value) {
                          if (value.isNotEmpty && index < 3) {
                            FocusScope.of(context)
                                .requestFocus(focusNodes[index + 1]);
                          }
                          if (value.isEmpty && index > 0) {
                            FocusScope.of(context)
                                .requestFocus(focusNodes[index - 1]);
                          }
                          checkOtpComplete();
                        },
                      ),
                    );
                  }),
                ),
                Row(
                  children: [
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        value: seconds / 30,
                        strokeWidth: 2,
                        color: Colors.green,
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(formatTime(seconds)),
                  ],
                )
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: 18),
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.green),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                ),
                child: Text(
                  "Buka WhatsApp",
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 20),
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.grey),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 6, horizontal: 24),
                ),
                child: Text(
                  "Masalah login atau daftar?",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 93, 93, 93),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class SuccessPage extends StatelessWidget {
  const SuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Belum sempet buat Halaman hehe, tapi berhasil kok",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}