import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:project_test/Page/Cart/cart_provider.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final String imageUrl;
  final double price;

  const ProductCard({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
            child: Image.network(
              imageUrl,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text("\$${price.toStringAsFixed(2)}",
                    style: const TextStyle(color: Colors.green, fontSize: 14)),
                const SizedBox(height: 8),
                Consumer<CartProvider>(
                  builder: (context, cart, child) {
                    return ElevatedButton(
                      onPressed: () {
                        cart.addToCart(
                          CartItem(
                            name: name,
                            imageUrl: imageUrl,
                            price: price,
                          ),
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Added to Cart ✅"),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white60,          // background color
                        minimumSize: const Size(50, 50),         // 👈 width & height
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16), // 👈 border radius
                        ),
                        elevation: 5, // optional shadow
                      ),
                      child: const Text(
                        "🛒",
                        style: TextStyle(
                          color: Colors.red, // text color
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
