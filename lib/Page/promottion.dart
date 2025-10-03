import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:project_test/Page/list_product.dart';
import 'package:project_test/Page/Cart/product_cart.dart'; // your ProductCard
import 'package:provider/provider.dart';
import 'package:project_test/Page/Cart/cart_provider.dart';

class Promotion extends StatelessWidget {
  const Promotion({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> imgList = [
      "https://giffiles.alphacoders.com/350/35051.gif",
      "https://i.pinimg.com/originals/f5/a4/b8/f5a4b81e874288de1ab8086bbe511968.gif",
      "https://i.pinimg.com/originals/45/d6/12/45d612f74af4d18d3f32d1ddc6ab4f30.gif",
    ];

    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// Horizontal scroll → productList
                SizedBox(
                  height: 300, // give fixed height
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: productList.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 20),
                    itemBuilder: (context, index) {
                      final product = productList[index];
                      return SizedBox(
                        width: 140,
                        child: ProductCard(
                          name: product["name"] ?? "No Name",
                          imageUrl: product["image"] ?? "",
                          price: product["price"] ?? 0.0,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                /// Carousel Slider
                CarouselSlider(
                  options: CarouselOptions(
                    height: 180,
                    autoPlay: true,
                    enlargeCenterPage: true,
                    aspectRatio: 16 / 9,
                    viewportFraction: 0.8,
                  ),
                  items: imgList.map((item) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        image: DecorationImage(
                          image: NetworkImage(item),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 30),

                /// Horizontal scroll → ProductList2
                SizedBox(
                  height: 300,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: ProductList2.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 20),
                    itemBuilder: (context, index) {
                      final product = ProductList2[index];
                      return SizedBox(
                        width: 140,
                        child: ProductCard(
                          name: product["name"] ?? "No Name",
                          imageUrl: product["image"] ?? "",
                          price: product["price"] ?? 0.0,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }
}
