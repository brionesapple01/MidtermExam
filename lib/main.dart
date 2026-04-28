import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductPage(),
    );
  }
}

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  final List<String> productNames = const [
    "Minimalist Cotton Tee",
    "Oversized Street Hoodie",
    "Slim Fit Polo Shirt",
    "Casual Denim Jacket",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Center(
          child: Container(
            width: 375,
            color: Colors.white,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [topImage(), content()],
                    ),
                  ),
                ),
                bottomBar(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget topImage() {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 420,
          child: Image.network(
            "https://static.wikia.nocookie.net/freen-sarocha/images/8/86/Mint-may24-tiffanynco01.jpg/revision/latest/scale-to-width-down/1200?cb=20240612054250",
            fit: BoxFit.cover,
          ),
        ),
        const Positioned(
          top: 12,
          left: 12,
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.arrow_back),
          ),
        ),
      ],
    );
  }

  Widget content() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "\$17,00",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            "Premium cotton streetwear designed for comfort and everyday style. Lightweight, breathable fabric perfect for casual wear.",
            style: TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }

  Widget chip(String text, bool selected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: selected ? Colors.pink.shade100 : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(text),
    );
  }

  Widget tag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(text),
    );
  }

  Widget productCard(String name, String imageUrl) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 10),
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
          const Text(
            "1780 ❤️",
            style: TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget productGrid(String name, int index) {
    final List<String> images = [
      "data:image/webp;base64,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",
      "https://www.bing.com/th/id/OIP.umCbQ-DWx0jIG4gsT6IZjAHaLa?w=201&h=310&c=7&r=0&o=7&pid=1.7&rm=3",
      "data:image/webp;base64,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",
      "https://www.bing.com/th/id/OIP.99bsP50B2nWpu7noJK13_wHaJ4?w=148&h=197&c=7&r=0&o=7&pid=1.7&rm=3",
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: NetworkImage(images[index % images.length]),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
        const Text("\$17,00", style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget rowArrow(String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
        const Icon(Icons.arrow_forward_ios, size: 16),
      ],
    );
  }

  Widget bottomBar() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        children: [
          const Icon(Icons.favorite_border),
          const SizedBox(width: 10),
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
              onPressed: () {},
              child: const Text("Add to cart"),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: () {},
              child: const Text("Buy now"),
            ),
          ),
        ],
      ),
    );
  }
}
