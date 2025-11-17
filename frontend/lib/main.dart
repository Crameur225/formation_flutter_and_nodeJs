import 'package:flutter/material.dart';
import 'package:frontend/services/api.dart';

void main() {
  runApp(MyApp());
}

//Home

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Formation",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

//Keyras

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

//

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Test api")),
      body: Center(
        child: FutureBuilder(
          future: ApiService.ping(),
          builder: (context, snap){
            if (!snap.hasData) {
              return CircularProgressIndicator();
            } else {
              return Text(snap.data.toString());
            }
          },
        ),
      ),
    );
  }
}
