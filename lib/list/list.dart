import 'package:flutter/material.dart';
import 'package:work6/list/list1.dart';





class Grizly extends StatelessWidget {
  const Grizly({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      color: Colors.blue,
      home: ListA(),
    );
  }
}





class ListA extends StatefulWidget {
  const ListA({super.key});

  @override
  State<ListA> createState() => _ListAState();
}

class _ListAState extends State<ListA> {

  final TextEditingController _controller = TextEditingController();
  late List<List1> filteredList;


@override
 void initState(){
  super.initState();
  filteredList = list1;
 }

 void search(String qr){
  setState(() {
    filteredList = list1.where((item){
      return item.Sur_Name
      .toLowerCase()
      .contains(qr.toLowerCase());
    }).toList();
  });
 }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text('search')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              controller: _controller,
              onChanged: search,
              decoration: InputDecoration(
                hintText: 'Search of name',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: filteredList.length,
                itemBuilder: (context, index){
                  final item = filteredList[index];

                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(item.photo),
                    ),
                    title: Text(item.Sur_Name),
                    subtitle: Text('${item.residence}, ${item.born}'),
                  );
                },
              )
            )


          

          
        ],
      ),
    );
  }
}