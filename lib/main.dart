import 'package:flutter/material.dart';
import 'services/time_service.dart';

void main() {
  TimeService.init();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  String hora = "";

  @override
  void initState() {
    super.initState();
    actualizarHora();
  }

  void actualizarHora() {
    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        hora = TimeService.getHoraActual();
      });

      actualizarHora();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Mi App Flutter"),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              
              CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage('assets/mi_foto.jpg'),
              ),

              SizedBox(height: 20),

              
              Text(
                "Randy Acevedo",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 20),

              
              Text(
                hora,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.blue,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
