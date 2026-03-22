import 'package:flutter/material.dart';
import 'otp_login.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState(); 
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController phoneController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () {
            // Aksi kembali
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.black87),
            onPressed: () {
              // Aksi bantuan
            },
          ),
          Container(
            margin: EdgeInsets.only(right: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey),
            ),
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(  margin: EdgeInsets.only(right: 10),
                  child: Image.asset('assets/image/translate.png', width: 12, ),
                ),
                Text('Bahasa Indonesia',
                  style: TextStyle(
                    fontSize: 12,
                  ),
                )
              ],
            ),
          )
        ],
      ),
      body: Container(
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Masukkan Nomor HP", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700,), textAlign: TextAlign.start,),
                Text("Nomor HP kamu akan digunakan untuk proses verifikasi dan masuk ke akun Gojek", style: TextStyle(color: const Color.fromARGB(255, 63, 63, 63), fontSize: 13, fontWeight: FontWeight.w500),),
                Container(
                  margin: EdgeInsets.only(top: 12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text("Nomor HP", style: TextStyle(fontWeight: FontWeight.w600),),
                          Text("*", style: TextStyle(color: Colors.red, fontWeight: FontWeight.w600),)
                        ],
                      ),
                        Container(
                          margin: EdgeInsets.only(top: 12),
                          child: Row(
                            children: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  side: BorderSide(color: const Color.fromARGB(255, 209, 209, 209)),
                                  backgroundColor: const Color.fromARGB(255, 247, 247, 247),
                                  padding: EdgeInsets.symmetric(horizontal: 8)
                                ),
                                onPressed: (){}, 
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    Container(
                                      margin: EdgeInsets.only(right: 6),
                                      child: Image.asset("assets/image/indonesia_flag.png", width: 20, height: 20,),
                                    ),
                                    Text("+62", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, height: 1, color: Colors.black),)
                                  ],
                                )
                              ),
                              SizedBox(width: 20),
                              Expanded(
                                child: TextField(
                                  controller: phoneController,
                                  keyboardType: TextInputType.phone,
                                  style: const TextStyle(fontSize: 14),
                                  decoration: InputDecoration(
                                    hintText: '81234567890',
                                    hintStyle: TextStyle(color: Colors.grey[400]),
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    enabledBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(color: Colors.grey[500]!),
                                    ),
                                    focusedBorder: UnderlineInputBorder(
                                      borderSide: const BorderSide(
                                          color: Color(0xFF00AA13), width: 1.5),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 8),
                          child: Text(
                            "Ada Kendala atau lupa nomor?",
                            style: TextStyle(
                              color: Colors.green[600],
                              fontSize: 13,
                              fontWeight: FontWeight.w600
                            )
                          ),
                        )
                      ],
                    ),
                  ),
                Container(
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 16),
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16)
                          ),
                          onPressed: () {
                            String phone = phoneController.text;

                            if (phone.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Nomor HP tidak boleh kosong")),
                              );
                              return;
                            }
                            
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OtpLoginPage(phoneNumber: phone,),
                              ),
                            );
                          }, 
                          child: Text("Lanjut", style: TextStyle(color: Colors.white),)
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(vertical: 12),
                        width: double.infinity,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Divider(color: Colors.grey),
                            ),

                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text("atau", style: TextStyle(color: const Color.fromARGB(255, 116, 116, 116), fontSize: 12, height: 0.8)),
                            ),

                            Expanded(
                              child: Divider(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 8),
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                            side: BorderSide(color: const Color.fromARGB(255, 207, 207, 207)),
                          ),
                          onPressed: () {
                            String phone = phoneController.text;

                            if (phone.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Nomor HP tidak boleh kosong")),
                              );
                              return;
                            }
                            
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OtpLoginPage(phoneNumber: phone,),
                              ),
                            );
                          }, 
                          child: Container(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  margin: EdgeInsets.only(right: 12),
                                  child: Image.asset("assets/image/Apple-Logo.png", width: 20, height: 20,),
                                ),
                                Text("Lanjut dengan Apple", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),),
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ) 
    );
  }
}