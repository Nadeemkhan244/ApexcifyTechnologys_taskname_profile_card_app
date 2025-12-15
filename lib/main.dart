import 'package:flutter/material.dart';

void main() => runApp(ApexcifyApp());

class ApexcifyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ApexcifyTechnology - Profile',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  // Example user data (replace with real data or wire to a model)
  final String imageUrl = 'https://i.pravatar.cc/300';
  final String name = 'Alex Johnson';
  final String email = 'alex.johnson@apexcify.com';
  final String bio = 'Product designer & developer. Passionate about building delightful mobile experiences and accessible UIs.';


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top container with background color
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.indigo, Colors.indigoAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // CircleAvatar placed in the center
                  CircleAvatar(
                    radius: 52,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 48,
                      backgroundImage: NetworkImage(imageUrl),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    email,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 18),

            // Short bio inside a Container
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    )
                  ],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'About',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      bio,
                      style: TextStyle(fontSize: 14, height: 1.4),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 18),

            // A few ListTiles for contact / info using ListTile widget
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                children: [
                  Card(
                    margin: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                    child: ListTile(
                      leading: Icon(Icons.email),
                      title: Text('Email'),
                      subtitle: Text(email),
                      trailing: Icon(Icons.copy),
                      onTap: () {
                        // just a placeholder, editing not implemented
                      },
                    ),
                  ),
                  Card(
                    margin: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                    child: ListTile(
                      leading: Icon(Icons.work),
                      title: Text('Company'),
                      subtitle: Text('ApexcifyTechnology'),
                    ),
                  ),
                  Card(
                    margin: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                    child: ListTile(
                      leading: Icon(Icons.location_on),
                      title: Text('Location'),
                      subtitle: Text('Peshawar, Pakistan'),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            // Optional: Log out or other action button inside a container
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60.0),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: Icon(Icons.logout),
                label: Text('Log out'),
                onPressed: () {},
              ),
            ),

            SizedBox(height: 30),
          ],
        ),
      ),

      // Floating Action Button to allow editing (no editing implemented)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // placeholder - editing functionality not required per task
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Edit action tapped (not implemented)')),
          );
        },
        child: Icon(Icons.edit),
      ),
    );
  }
}

