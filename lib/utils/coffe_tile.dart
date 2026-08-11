import 'package:flutter/material.dart';


class CoffeTile extends StatelessWidget{
  final String coffeImagePath;
  final String coffeName;
  final String coffePrice;
  const CoffeTile({super.key, required this.coffeImagePath, required this.coffeName, required this.coffePrice});

    @override
  Widget build(BuildContext context) {
      return Padding(
              padding: EdgeInsets.all(10.0),
              child:Container(
                decoration: BoxDecoration(
              color: Colors.black45,
                borderRadius: BorderRadius.circular(12.0),                ),
              width: 200.0,
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(  
              
                    borderRadius: BorderRadius.circular(12.0),
                    child: Image.asset(
                      coffeImagePath,
                      height: 150.0,
                      width: 200.0,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(coffeName, style: TextStyle(fontSize: 20.0),),
                        SizedBox(height: 4.0,),
                        Text('With Almond Milk', style: TextStyle(color: Colors.grey[700]),)
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(coffePrice, style: TextStyle(fontSize: 18.0),),
                      Container(
                        padding: EdgeInsets.all(4.0),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(6.0)
                        ),
                        child: Icon(Icons.add),
                      )
                    ],
                  )
                ],
              )
              
              )
              // color: Colors.grey,
        );
  }

}