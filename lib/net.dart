import 'package:flutter/material.dart';
import 'package:work6/list/list1.dart';

class Net extends StatelessWidget {
  const Net({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Screen 2'),
      ),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: ListView.builder(
          itemCount: (list1.length / 2).ceil(),
          itemBuilder: (context, rowIndex){
            int firstIndex = rowIndex * 2;
            int secondIndex = firstIndex + 1;

            return Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClipRRect(
                  borderRadius:BorderRadius.circular(12),
                  child: Image.network(
                    list1[firstIndex].photo,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                  ),
                  SizedBox(height: 10,),
                  Text(
                    list1[firstIndex].Sur_Name,
                    style: TextStyle(fontWeight: FontWeight.bold),

                  ),

              ],
              ),
                
              ),
                
                Expanded(
                  child: secondIndex < list1.length
                 ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          list1[secondIndex].photo,
                          height: 180,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        list1[secondIndex].Sur_Name,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                  
                    ]
                  
                  )
                  
                  :SizedBox(),
                  
                
                  ),
            
                ],
              )
            );
            
              
          },
        ),
        ),
    );
  }
}