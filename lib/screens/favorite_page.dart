import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'detail_page.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Center(child: Text('Silakan login untuk melihat favorite.'));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Berita Tersimpan'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('favorites')
            .where('user_id', isEqualTo: user.uid) // Cukup panggil where saja
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          // PERBAIKAN: Menampilkan error asli dari Firebase ke layar
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Error Asli Firebase:\n\n${snapshot.error}', 
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            );
          }
          
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text('Belum ada berita yang disimpan.', style: TextStyle(fontSize: 16, color: Colors.grey)),
            );
          }

          final favorites = snapshot.data!.docs;

          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final data = favorites[index].data() as Map<String, dynamic>;
              
              final Map<String, dynamic> articleObj = {
                'id': int.tryParse(data['article_id'].toString()) ?? 0,
                'title': data['title'],
                'image_url': data['image_url'],
                'news_site': data['news_site'],
                'summary': 'Buka tautan asli untuk membaca selengkapnya.', 
              };

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(8),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      data['image_url'] ?? '',
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported),
                    ),
                  ),
                  title: Text(
                    data['title'] ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(data['news_site'] ?? '', style: const TextStyle(color: Colors.blueAccent)),
                  ),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(article: articleObj)));
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}