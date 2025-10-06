import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final List<Map<String, String>> teamMembers = [
    {'Nama': 'Defdava Anandhia Haryadi', 'NIM': '21120123120024'},
  ];

  // Fungsi untuk menampilkan dialog placeholder
  void _showLinkDialog(String platform, String url) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(platform),
        content: Text('Link: $url'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: const Color.fromARGB(255, 13, 105, 225),
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: FractionallySizedBox(
              alignment: Alignment.topCenter,
              heightFactor: 0.5,
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                    image: NetworkImage(
                      'https://cdn.myanimelist.net/s/common/uploaded_files/1444014275-106dee95104209bb9436d6df2b6d5145.jpeg',
                    ),
                  ),
                  color: Color.fromARGB(128, 255, 252, 252),
                ),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 100.0,
                  height: 100.0,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage(
                        'https://github.com/Defdava/Music/blob/67b0e9cd70296dc835546f76a8c392abd64647d0/WhatsApp%20Image%202025-09-29%20at%2010.12.45_b07d7788.jpg?raw=true',
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16.0),
                for (var member in teamMembers)
                  Column(
                    children: [
                      Text(
                        member['Nama'] ?? 'No Name',
                        style: const TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8.0),
                      Text(
                        member['NIM'] ?? 'No NIM',
                        style: const TextStyle(fontSize: 16.0),
                      ),
                    ],
                  ),
                const SizedBox(height: 16.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // GitHub
                    InkWell(
                      onTap: () => _showLinkDialog('GitHub', 'https://github.com/Defdava'),
                      child: Column(
                        children: const [
                          Icon(Icons.code, size: 36, color: Colors.black),
                          SizedBox(height: 4),
                          Text('GitHub'),
                        ],
                      ),
                    ),
                    const SizedBox(width: 40),
                    // Instagram
                    InkWell(
                      onTap: () => _showLinkDialog('Instagram', 'https://www.instagram.com/_defdavaah/'),
                      child: Column(
                        children: const [
                          Icon(Icons.camera_alt, size: 36, color: Colors.pink),
                          SizedBox(height: 4),
                          Text('Instagram'),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
