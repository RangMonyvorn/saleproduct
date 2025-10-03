import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:project_test/Page/Cart/cart_provider.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    // Slider images

    final List<String> imgSlider = [
      "https://giffiles.alphacoders.com/350/35051.gif",
      "https://i.pinimg.com/originals/f5/a4/b8/f5a4b81e874288de1ab8086bbe511968.gif",
      "https://i.pinimg.com/originals/45/d6/12/45d612f74af4d18d3f32d1ddc6ab4f30.gif",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("New Order"),
        backgroundColor: Colors.green,
        elevation: 0,
      ),
      body: cart.lastOrder.isEmpty
          ? const Center(
        child: Text(
          "❌ No recent order",
          style: TextStyle(fontSize: 18),
        ),
      )
          : Column(
        children: [
          // 🔥 Cool image slider
          CarouselSlider(
            options: CarouselOptions(
              height: 200,
              autoPlay: true,
              enlargeCenterPage: true,
            ),
            items: imgSlider.map((url) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  url,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 15),

          // Order items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: cart.lastOrder.length,
              itemBuilder: (context, index) {
                final item = cart.lastOrder[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 5,
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        item.imageUrl,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      item.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Text(
                      "Qty: ${item.quantity} • \$${item.price.toStringAsFixed(2)}",
                    ),
                    trailing: Text(
                      "\$${(item.price * item.quantity).toStringAsFixed(2)}",
                      style: const TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              },
            ),
          ),

          // Total
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey, width: 0.5)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Total:",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                Text(
                  "\$${cart.lastOrderTotal.toStringAsFixed(2)}",
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green),
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }
}
