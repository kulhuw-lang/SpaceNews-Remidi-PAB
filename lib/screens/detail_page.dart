import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DetailPage extends StatefulWidget {
  final Map<String, dynamic> article;

  // PERBAIKAN: Penulisan constructor yang benar
  const DetailPage({super.key, required this.article});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isFavorite = false;
  final User? currentUser = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();
    _checkFavoriteStatus();
  }

  Future<void> _checkFavoriteStatus() async {
    if (currentUser == null) return;
    
    final docId = '${currentUser!.uid}_${widget.article['id']}';
    final docSnapshot = await FirebaseFirestore.instance.collection('favorites').doc(docId).get();
    
    if (docSnapshot.exists && mounted) {
      setState(() => isFavorite = true);
    }
  }

  Future<void> _toggleFavorite() async {
    if (currentUser == null) return;
    
    final docId = '${currentUser!.uid}_${widget.article['id']}';
    final docRef = FirebaseFirestore.instance.collection('favorites').doc(docId);

    if (isFavorite) {
      await docRef.delete();
      if (!mounted) return;
      setState(() => isFavorite = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Dihapus dari Favorite')));
    } else {
      await docRef.set({
        'user_id': currentUser!.uid,
        'article_id': widget.article['id'].toString(),
        'title': widget.article['title'],
        'image_url': widget.article['image_url'],
        'news_site': widget.article['news_site'],
        'saved_at': FieldValue.serverTimestamp(),
      });
      if (!mounted) return;
      setState(() => isFavorite = true);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ditambahkan ke Favorite')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ruang Baca', style: TextStyle(fontSize: 18)),
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.grey,
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.article['image_url'] ?? '',
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const SizedBox(
                height: 250, 
                child: Center(child: Icon(Icons.broken_image, size: 50))
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.article['title'] ?? 'Tanpa Judul',
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      widget.article['news_site'] ?? 'Unknown Source',
                      style: TextStyle(color: Colors.blue.shade900, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Ringkasan Berita',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.article['summary'] ?? 'Tidak ada ringkasan yang tersedia.',
                    style: const TextStyle(fontSize: 16, height: 1.6, color: Colors.black87),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}