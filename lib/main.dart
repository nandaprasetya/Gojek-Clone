import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../pages/auth/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LandingPage(),
    );
  }
}

class LandingPage extends StatelessWidget{
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/image/Gojek_logo.png',
            width: 90,),
            Container(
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
                    ),)
                ],
              ),
            )
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16), 
        child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(
            child: Text(""),
          ),
          Container(
            child: CarouselSlider(
                options: CarouselOptions(
                  autoPlay: true,
                  height: 380,
                  enlargeCenterPage: true,
                  viewportFraction: 1.0,
                ),
                items: [
                  buildItem("assets/image/landing_slide_1.png", "Selamat datang di Gojek!", "aplikasi yang membuat hidupmu lebih nyaman. Siap bantu kebutuhanmu, kapan pun, dimana pun."),
                  buildItem("assets/image/landing_slide_2.png", "Selamat datang di Gojek!", "aplikasi yang membuat hidupmu lebih nyaman. Siap bantu kebutuhanmu, kapan pun, dimana pun."),
                  buildItem("assets/image/landing_slide_3.png", "Selamat datang di Gojek!", "aplikasi yang membuat hidupmu lebih nyaman. Siap bantu kebutuhanmu, kapan pun, dimana pun."),
                  buildItem("assets/image/landing_slide_4.png", "Selamat datang di Gojek!", "aplikasi yang membuat hidupmu lebih nyaman. Siap bantu kebutuhanmu, kapan pun, dimana pun."),
                ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: TextStyle(color: Colors.black, fontSize: 13),
                    children: [
                      TextSpan(text: "Dengan melanjutkan, saya setuju data pribadi saya diproses sesuai "),
                      TextSpan(text: "Ketentuan Layanan",
                        style: TextStyle(
                        color: Colors.green,
                        fontSize: 13,
                      ),),
                      TextSpan(text: " & "),
                      TextSpan(text: "Pemberitahuan Privasi Gojek",
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 13,
                      ),)
                    ]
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
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginPage(),
                              ),
                            );
                          }, 
                          child: Text("Masuk", style: TextStyle(color: Colors.white),)
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 8),
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                            side: BorderSide(color: Colors.green),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginPage(),
                              ),
                            );
                          }, 
                          child: Text("Belum ada akun? Daftar dulu", style: TextStyle(fontWeight: FontWeight.w700, color: Colors.green),)
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
      )
    );
  }

  Widget buildItem(String url, String header, String description) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      margin: EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 10),
            child: Image.asset(url),
          ),
          Text(
            header, 
            textAlign: TextAlign.center, 
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 22,
            ),
          ),
          Text(description, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
