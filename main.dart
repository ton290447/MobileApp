import 'package:flutter/material.dart';
import 'foodMenu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: '6806022511102'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<foodMenu> menu = [
    foodMenu("ข้าวไข่เจียว", "40"),
    foodMenu("ข้าวไข่เจียว+หมูสับ", "50"),
    foodMenu("ข้าวไข่เจียว+ปูอัด", "45"),
    foodMenu("ข้าวไข่ดาว", "30"),
    foodMenu("ข้าวไข่ดาว+หมู", "60")
  ];



  int number = 0;

/*
  void _incrementCounter() {
    setState(() {
      number++;
    });
  }
  */

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: menu.length,
          itemBuilder: (BuildContext context, int index) {
            foodMenu food = menu[index];
            return ListTile(
              leading: Icon(Icons.add_shopping_cart_sharp),
              title: Text("เมนนูที่ ${index + 1} ", style: TextStyle(fontSize: 30, color: Colors.black),),
              subtitle: Text(food.name + " ราคา " + food.price + " บาท" , style: TextStyle(fontSize: 20 , color: Colors.green),),
              );
          },
        ),
      ),
/*
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
*/
    );
  }


  List<Widget> getData(int countlist) {
    List<Widget> data = [];
    data.add(
      const Text(
        'กดปุ่ม จำนวนกี่ครั้งเเล้ว : ',
        style: TextStyle(fontSize: 30, color: Colors.red),
      ),
    );
    data.add(
      Text('$number', style: TextStyle(fontSize: 30, color: Colors.red)),
    );


    // data.add(Text("เพิ่มข้อมูล 1 "));
    // data.add(Text("เพิ่มข้อมูล 2 "));

    // for (var i = 1; i <= countlist; i++) {
    //   data.add(Text("ทดสอบ List with for รอบที่ $i"));
    // }

    for (int i = 1; i <= countlist; i++) {
      var menu = ListTile(
        title: (Text("เมนูที่ $i")),
        subtitle: Text(("รายละเอียดของเมนู $i คือ ")),
      );

      data.add(menu);
    }
    return data;
  }
}
