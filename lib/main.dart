import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var cont1 = TextEditingController();
  var cont2 = TextEditingController();
  var Calculate = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calcultor'),
        backgroundColor: Colors.greenAccent.shade400,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.lightBlue.shade100,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              height: double.infinity,
              width: 400,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextField(
                    keyboardType: TextInputType.number,
                    controller: cont1,
                    decoration: InputDecoration(
                      labelText: 'Enter First Number',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(21),
                      ),
                    ),
                  ),
                  SizedBox(height: 11),
                  TextField(
                    keyboardType: TextInputType.number,
                    controller: cont2,
                    decoration: InputDecoration(
                      labelText: 'Enter Second Number',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(21),
                      ),
                    ),
                  ),
                  SizedBox(height: 21),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal.shade300,
                        ),
                        onPressed: () {
                          var fNum = int.tryParse(cont1.text) ?? 0;
                          var sNum = int.tryParse(cont2.text) ?? 0;
                          Calculate = fNum + sNum;
                          setState(() {});
                        },
                        child: Text('Sum'),
                      ),
                      SizedBox(width: 21),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal.shade300,
                        ),

                        onPressed: () {
                          var fNum = int.tryParse(cont1.text) ?? 0;
                          var sNum = int.tryParse(cont2.text) ?? 0;

                          setState(() {
                            Calculate = fNum - sNum;
                          });
                        },
                        child: Text('Sub'),
                      ),
                      SizedBox(width: 21),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal.shade300,
                        ),

                        onPressed: () {
                          var fNum = int.tryParse(cont1.text) ?? 0;
                          var sNum = int.tryParse(cont2.text) ?? 0;
                          Calculate = fNum * sNum;
                          setState(() {});
                        },
                        child: Text('Multi'),
                      ),
                      SizedBox(width: 21),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal.shade300,
                        ),

                        onPressed: () {
                          var fNum = int.tryParse(cont1.text) ?? 0;
                          var sNum = int.tryParse(cont2.text) ?? 0;
                          Calculate = fNum ~/ sNum;
                          setState(() {});
                        },
                        child: Text('Div'),
                      ),
                    ],
                  ),
                  SizedBox(height: 11),
                  Text(
                    'Calculation : $Calculate ',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
