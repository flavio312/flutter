import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String email;

  const ProfileCard({
    Key? key,
    required this.imageUrl,
    required this.name,
    required this.email,
  }) : super(key: key);

  IconData (String email){
    if (email.contains('@gmail.com')){
      return const Icon(Icons.email_rounded);
    }else if (email.contains('@hotmail.com')){
      return const Icon(Icons.email);
    }else if (email.contains('@outlook.com')){
      return const Icon(Icons.alternate_email);
    }else if (email.contains('@ids.upchiapas.edu.mx')){
      return const Icon(Icons.email_outlined);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5.0,
      margin: const EdgeInsets.all(20.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            CircleAvatar(
              radius: 50.0,
              backgroundImage: NetworkImage(imageUrl),
            ),
            const SizedBox(height: 15.0),
            Text(
              name,
              style: const TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                IconData(email),
                const SizedBox(width: 8.0),
                Text(
                  email,
                  style: const TextStyle(
                    fontSize: 16.0,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}