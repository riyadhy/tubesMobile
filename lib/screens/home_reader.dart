import 'package:flutter/material.dart';
import '../widgets/bottom_nav_reader.dart';

class HomeReader extends StatelessWidget {
  const HomeReader({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffe8f0fb),
      bottomNavigationBar: const BottomNavReader(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("BisNews",
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 22)),
              const SizedBox(height: 10),

              // Search
              TextField(
                decoration: InputDecoration(
                  hintText: "search",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
              ),

              const SizedBox(height: 20),
              const Text("Featured",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              // Featured Image
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  "https://picsum.photos/600/300",
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),
              const Text("News",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              Wrap(
                spacing: 10,
                children: [
                  tag("Ekonomi"),
                  tag("Finance"),
                  tag("Market"),
                  tag("Invest"),
                  tag("Money"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget tag(String name) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.black45)),
      child: Text(name),
    );
  }
}
