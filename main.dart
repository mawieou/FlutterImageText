import 'package:flutter/material.dart';

/* The purpose of this syntax is to import the flutter material design library widgets tools for
building the material design UI (google design system)

import - dart keyword to include external libraries

package:flutter - refers to the material that comes with flutter

this is essential for building flutter apps w/ a standard UI.
 */

void main() { // Entry point of a flutter app
  runApp(const MyApp()); // runApp() that initialize the app and attached the root widget(MyApp to the screen
//creates an instance of the MyApp widget, that marked cont for compile-time (immutable)
}

class MyApp extends StatelessWidget {
  //MyApp is a custom class that extends StatelessWidget
  //statelesswidget - base class for widget that do not hold mutable state
  const MyApp({super.key}); //constructor

@override
  Widget build(BuildContext context) {
    return MaterialApp( // app structure
        title: 'Hello Flutter',
        theme: ThemeData( //primary color palette
          primarySwatch: Colors.red,
        ),
        home: const MyHomePage(), //initial screen
    );

  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hello Flutter App"),
      ), //AppBar   //
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/ningning.jpeg',
          width: 200,
          height: 300,),
          const SizedBox(height: 50),
          const Text(
            'Ning Yizhuo (Ningning)',
          style: TextStyle(fontSize: 30)
          ),
          const Text(
            'Sypnosis:',
          style: TextStyle(fontSize: 25)
          ),
          const Text(
            'Ning Yizhuo, known as "Ningning", is a Chinese singer and the main vocalist of the K-pop girl group aespa, admired for her powerful voice, artistic charm, and global influence in both music and fashion',
          style: TextStyle(fontSize: 25)
          )
        ],
        )
      )
    );
  }
}
