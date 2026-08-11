import 'package:flutter/material.dart';
import 'package:coffee_ui/utils/coffe_type.dart';
import 'package:coffee_ui/utils/coffe_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(right: 25.0),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Icon(Icons.menu),
        title: Text('Coffe Shop'),
        actions: [Icon(Icons.person)],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.grey[900],
        iconSize: 30.0,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Menu'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Noti',
          ),
        ],
      ),
      body: Column(
        children: [

          // Header Text

          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 30.0),
            child: Text(
              'Find The Best Coffe For You',
              style: TextStyle(
                fontSize: 30.0,
                color: Color.fromARGB(255, 160, 159, 158),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
  // Search Bar
          SizedBox(height: 25.0,),
          Padding(padding: const EdgeInsetsGeometry.symmetric(horizontal: 25.0),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search...',
                hintStyle: TextStyle(color: Color.fromARGB(255, 160, 159, 158)),
                filled: true,
                fillColor: Colors.grey[800],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
            SizedBox(height: 20.0,),
            // Selected items 
            Container(
              // backgroundColor: Colors.red[800],
              height: 50.0,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  CoffeType(coffeText: 'Cappuccino', isSelect: true),
                  CoffeType(coffeText: 'Latte', isSelect: false),
                  CoffeType(coffeText: 'Black', isSelect: false),
                  CoffeType(coffeText: 'Tea', isSelect: false),
                    CoffeType(coffeText: 'Black', isSelect: false),
                  CoffeType(coffeText: 'Tea', isSelect: false),
                    CoffeType(coffeText: 'Black', isSelect: false),
                  CoffeType(coffeText: 'Tea', isSelect: false),
                    CoffeType(coffeText: 'Black', isSelect: false),
                  CoffeType(coffeText: 'Tea', isSelect: false),
                ],
              ),
            ),

            // List of Coffe
              SizedBox(height: 15.0,),
            Expanded(
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  CoffeTile(coffeImagePath: 'lib/images/Coff.jpg', coffeName: 'Cappuccino', coffePrice: '\$4.99'),
                  CoffeTile(coffeImagePath: 'lib/images/Cof.jpg', coffeName: 'Latte', coffePrice: '\$5.99'),
                  CoffeTile(coffeImagePath: 'lib/images/Coffe.jpg', coffeName: 'Black', coffePrice: '\$3.99'),
                  CoffeTile(coffeImagePath: 'lib/images/Coff.jpg', coffeName: 'Tea', coffePrice: '\$2.99'),
                ],
              ),
            ),

            // List of Coffe
              
        ],
      ),
      
    );
  }
}
