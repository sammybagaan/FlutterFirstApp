import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FirstScreen(),
    );
  }
}

class FirstScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Act #1')),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE3F2FD), Color(0xFFFFFFFF)],
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Text(
                      'Bagaan, Sammy',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text('Global Reciprocal Colleges'),
                    Text('CCS-BSIT'),
                    Text('3rd yr'),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Text(
                'About Me:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                  'my name sammy bagaan 22yrs old from longos malabon city and my hobbies is playing mobile games and bassketball watching movie.'),
              SizedBox(height: 16),
              Text(
                'Skills:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(' \n•Basic html\n• Trouble shooting\n• basic java'),
              SizedBox(height: 16),
              Text(
                'Contact Me:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),  
              Text('Email: sammybagaan00@gmail.com\nPhone: +63 994 279 2656'),
              SizedBox(height: 32),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SecondScreen()),
                    );
                  },
                  child: Text('My project'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Projects')),
      body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
      image: DecorationImage(
      image: AssetImage('assets/background.jpg'), // add the image to your project + pubspec.yaml
          fit: BoxFit.cover,
  ),
),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProjectCard('Project 1', 'Liga Sa court sa pathfit', 'Kailangan nang sampung team kada sasali para manalo nang money at isang trope.'),
              SizedBox(height: 16),
              _buildProjectCard('Project 2', 'educ kareton', 'Nag tuturo kami sa mga bata at pag tapos turoan ay binibigyan namin nang pag kain para lalo sumama ulit sa next meeting.'),
              SizedBox(height: 16),
              _buildProjectCard('Project 3', 'HTML kay sir masin', 'Gumawa kami nang code para maka pasa sa kaniya nang first sim.'),
              SizedBox(height: 32),
              Center(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('GO BACK'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProjectCard(String projectNumber, String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$projectNumber: $title',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(description),
        Divider(),
      ],
    );
  }
}