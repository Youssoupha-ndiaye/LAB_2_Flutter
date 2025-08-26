import 'dart:math';

import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Jours aleatoires",
      debugShowCheckedModeBanner: false,
      home: joursaleatoire(),
    );
  }
}

class joursaleatoire extends StatefulWidget {
  const joursaleatoire({super.key});

  @override
  State<joursaleatoire> createState() => _joursaleatoireState();
}

class _joursaleatoireState extends State<joursaleatoire> {
  List<String> jours = [
    "Lundi",
    "Mardi",
    "Mercredi",
    "Jeudi",
    "Vendredi",
    "Samedi",
    "Dimanche"
  ];
  int jour_courant = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Application Jours aléatoire" , style: TextStyle(color: Colors.blue),),
        centerTitle: true,
      ),
      body: Container(
        child: Center(
          child : Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text("cliquez pour avoir un nouveau jour", style: TextStyle(fontSize: 40 , color: Colors.red),),
            Text(jours[jour_courant], style: TextStyle(fontSize: 40),),
            ElevatedButton(onPressed: () {
              setState(() {
                jour_courant = Random().nextInt(7);
              }); 
            }, 
            child: Text("Générer un jour aléatoire"),)
          ],
        ),
      ),
      ),
    );
  }
}
      