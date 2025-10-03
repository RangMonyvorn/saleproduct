import 'package:flutter/material.dart';
import 'package:project_test/Page/list_product.dart';
import 'package:project_test/Page/Cart/cart_provider.dart';
import 'package:provider/provider.dart';
import 'package:project_test/Page/Cart/product_cart.dart'; // <-- Import your reusable card

class PageAll extends StatelessWidget {
  const PageAll({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: Column(
          children: [
            const SizedBox(height: 30),

            // overflow 1 → productList
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: productList.map((product) {
                  return SizedBox(
                    width: 150,
                    height: 300,
                    child: ProductCard(
                      name: product["name"] ?? "No Name",
                      imageUrl: product["image"],
                      price: product["price"],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 30),

            // Banner
            Container(
              height: 200,
              width: 350,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.green,
                image: const DecorationImage(
                  image: NetworkImage(
                    "https://24.media.tumblr.com/faf033bf2189ca40a20237d0679818d8/tumblr_mlbci7HIta1snfo42o1_500.gif",
                  ),
                  fit: BoxFit.fill,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // overflow 2 → ProductList2
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ProductList2.map((product) {
                  return SizedBox(
                    width: 150,
                    height: 300,
                    child: ProductCard(
                      name: product["name"] ?? "No Name",
                      imageUrl: product["image"],
                      price: product["price"],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 30),

            // overflow 3 → ProductList3
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ProductList3.map((product) {
                  return SizedBox(
                    width: 150,
                    height: 300,
                    child: ProductCard(
                      name: product["name"] ?? "No Name",
                      imageUrl: product["image"],
                      price: product["price"],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 30),

            // Footer
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  "Made with ❤️ for you",
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
