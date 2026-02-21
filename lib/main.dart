

import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:work6/list/list.dart';
import 'package:work6/net.dart';
import 'package:work6/profile.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      theme: ThemeData.dark(),
      home: FunctionScreen(
        
      ),
    );
  }
}


class FunctionScreen extends StatefulWidget {
  const FunctionScreen({super.key});

  @override
  State<FunctionScreen> createState() => _FunctionScreenState();
}

class _FunctionScreenState extends State<FunctionScreen> {
  int currentIndex = 0;
  List<Widget> views = [
    ListA(),
    Net(),
    Profile()
  ];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        flexibleSpace: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [Text('Main Screen')],),
        ),
       
      ),
      body: IndexedStack(
        index: currentIndex,
        children: views,
      ),
      bottomNavigationBar: Container(
        
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
        ),
        child: SafeArea(
          child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 15.0, vertical: 8),
          child: GNav(
             rippleColor: Colors.red,
              hoverColor: Colors.red,
              gap: 8,
              activeColor: Colors.green,
              iconSize: 24,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              duration: Duration(milliseconds: 500),
              tabBackgroundColor: Colors.grey[100]!,
              color: Colors.black,
            tabs: [
              GButton(
                icon: Icons.search,
                iconColor: Colors.white,
                text: 'search',
                onPressed: (){
                  Navigator.push(context,
                  MaterialPageRoute(builder: (_) => ListA()));
                }),
              GButton(
                icon: Icons.man_2,
                iconColor: Colors.white,
                text: 'man',
                onPressed: (){
                  Navigator.push(context,
                  MaterialPageRoute(builder: (_) => Net()));
                }),
              GButton(
                icon: Icons.person,
                iconColor: Colors.white,
                text: 'profile',
                onPressed: (){
                  Navigator.push(
                    context,
                  MaterialPageRoute(builder: (_) => Profile()));
                }),
            ],
            ),
          ),
      ),
      )
    );
  }
}



