import 'package:flutter/material.dart';
import 'Journal.dart'; // Ensure this filename is lowercase

class HomePage extends StatelessWidget {
  static const String id='HomePage';
  final String username;


  const HomePage({super.key, required this.username});

  void _logout(BuildContext context) {
    Navigator.pop(context); // You can replace this with actual logout logic if needed
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'images/background.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // Foreground Content
          ListView(
            padding: const EdgeInsets.only(top: 100, bottom: 80),
            children: [
              Center(
                child: Text(
                  'Personal App',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 255, 104, 17),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Images 1 & 2 side by side
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              // Add Weather feature here
                            },
                            child: AspectRatio(
                              aspectRatio: 1,
                              child: Image.asset('images/img1.jpg', fit: BoxFit.cover),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Weather',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => JournalPage(username: username),
                                ),
                              );
                            },
                            child: AspectRatio(
                              aspectRatio: 1,
                              child: Image.asset('images/img2.jpg', fit: BoxFit.cover),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Journal',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Centered Image 3
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 100.0),
                  child: GestureDetector(
                    onTap: () {
                      // Add feature for Image 3
                    },
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Image.asset('images/img3.jpg', fit: BoxFit.cover),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // 🔸 Logout Button 🔸
              Center(
                child: ElevatedButton(
                  onPressed: () => _logout(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrangeAccent,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Logout',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}