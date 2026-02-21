import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    final String photoUrl = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0yFziRE1dBD3_t_kEojdeMY7m-wXWUpq0Rg&s';
    final String firstName = 'Uzumaki';
    final String lastName = 'Naruto';
    final String residence = 'Konoha';
    final String birthYear = '1998';

    return Scaffold(
      appBar: AppBar(
        title: Text('personal account'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 90,
              backgroundImage: NetworkImage(photoUrl),
            ),
            SizedBox(height: 20),
            Text('$firstName $lastName',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            )
            ),
            SizedBox(height: 10),
            Text(residence,
            style: TextStyle(
              fontSize: 18,
              color: Colors.red,
            ),
            ),
            Text('birthday $birthYear',
            style: TextStyle(
              fontSize: 16,
              color: Colors.orange
            ),
            ),

          ],
        ),
      ),
    );
  }
}