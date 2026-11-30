import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "My App",
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hello World!")),
      body: Center(
        child: Column(
          children: [
            Text(
              "มีดอกไม้กี่ดอก?",
              style: TextStyle(fontSize: 40, color: Colors.lime),
            ),
            Image(
              image: NetworkImage(
                "https://p0.piqsels.com/preview/829/875/729/photo-pic-pixabay-mauryan-pentool.jpg",
              ),
            ),
            Text(
              count.toString(),
              style: TextStyle(
                fontSize: 40,
                color: const Color.fromARGB(255, 8, 236, 0),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            count++;
          });
        },
        child: Icon(Icons.add_rounded),
      ),
    );
  }
}
