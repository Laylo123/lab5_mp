import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Flutter Lab 5')),
        body: Center(child: UserProfileCard()), // Change this to test other widgets
      ),
    );
  }
}

// Task 1: Container Widget
class MyContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.redAccent,
        borderRadius: BorderRadius.circular(10),
      ),
      margin: const EdgeInsets.all(20.0),
      height: 150,
      width: 100,
      child: const Icon(Icons.home, size: 50),
    );
  }
}

// Task 2: Column & Row Widgets
class MyColumnRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
      ],
    );
  }
}

// Task 3: TextField Widget
class MyTextField extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter your password',
        icon: Icon(Icons.lock),
      ),
      obscureText: true,
    );
  }
}

// Task 4: Expanded and Spacer
class MyExpandedSpacer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(height: 100, color: Colors.red),
        ),
        Spacer(),
        Expanded(
          child: Container(height: 100, color: Colors.green),
        ),
      ],
    );
  }
}

// Challenge 1: User Profile Card
class UserProfileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(child: Text('A')),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('User Name', style: TextStyle(fontSize: 20)),
                    Text('@username', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text('A short bio about the user goes here...'),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(onPressed: () {}, child: Text('Follow')),
              ElevatedButton(onPressed: () {}, child: Text('Message')),
            ],
          ),
        ],
      ),
    );
  }
}
