import 'package:flutter/material.dart';
import 'main_dashboard.dart'; 

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                'https://img.freepik.com/free-vector/online-article-concept-illustration_114360-5193.jpg', 
                height: 250,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 40),
              const Text(
                'Welcome to SpaceNews Core Application',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Temukan berita luar angkasa dan teknologi terkini secara real-time dari seluruh dunia.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // Wajib masuk ke MainDashboard agar Navigation Bar di bawah terbawa
                    Navigator.pushReplacement(
                      context, 
                      MaterialPageRoute(builder: (context) => const MainDashboard())
                    );
                  },
                  child: const Text('Mulai Membaca'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}