import 'package:flutter/material.dart';

void main() => runApp(KeepSakeApp());

class KeepSakeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Keep Sake',
      theme: ThemeData(
        primaryColor: Color(0xFF4A2C1A),
        scaffoldBackgroundColor: Color(0xFFFFF6F0),
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF4A2C1A),
        title: Text('Keep Sake', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome back 👋', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text('Keep your sweet memories safe', style: TextStyle(color: Colors.grey)),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(color: Color(0xFFD4AF37), borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  Icon(Icons.favorite, color: Colors.white, size: 40),
                  SizedBox(width: 12),
                  Expanded(child: Text('Memory of the Day\n1 Year Ago Today', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold))),
                ],
              ),
            ),
            SizedBox(height: 20),
            Text('Recent Memories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: [
                  memoryCard('Birthday with Mama', 'Dec 10, 2025'),
                  memoryCard('Beach Day with Friends', 'Nov 2, 2025'),
                  memoryCard('My First Day at Work', 'Oct 15, 2025'),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFFD4AF37),
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => SaveMemoryScreen()));
        },
      ),
    );
  }

  Widget memoryCard(String title, String date) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: Color(0xFF4A2C1A), child: Icon(Icons.photo, color: Colors.white)),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(date),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

class SaveMemoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF4A2C1A),
        title: Text('Save New Memory', style: TextStyle(color: Colors.white)),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              height: 180,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Color(0xFFD4AF37))),
              child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_a_photo, size: 50, color: Color(0xFFD4AF37)), Text('Tap to add photo')])),
            ),
            SizedBox(height: 16),
            TextField(decoration: InputDecoration(labelText: 'Memory Title', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
            SizedBox(height: 12),
            TextField(decoration: InputDecoration(labelText: 'Date', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
            SizedBox(height: 12),
            TextField(maxLines: 3, decoration: InputDecoration(labelText: 'What happened?', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity, height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF4A2C1A)),
                onPressed: () { Navigator.pop(context); },
                child: Text('Save Memory', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
