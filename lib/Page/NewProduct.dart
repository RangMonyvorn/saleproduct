import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:project_test/Page/list_product.dart';
import 'package:project_test/Page/Cart/product_cart.dart'; // optional if using ProductCard
import 'package:provider/provider.dart';
import 'package:project_test/Page/Cart/cart_provider.dart';

class NewProduct extends StatelessWidget {
  const NewProduct({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> imgSlider = [
      "https://giffiles.alphacoders.com/350/35051.gif",
      "https://i.pinimg.com/originals/f5/a4/b8/f5a4b81e874288de1ab8086bbe511968.gif",
      "https://i.pinimg.com/originals/45/d6/12/45d612f74af4d18d3f32d1ddc6ab4f30.gif",
    ];

    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// Horizontal scroll → productList
                SizedBox(
                  height: 300,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: productList.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 20),
                    itemBuilder: (context, index) {
                      final product = productList[index];

                      // Using ProductCard to allow Add to Cart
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

                /// Carousel Slider
                CarouselSlider(
                  options: CarouselOptions(
                    autoPlay: true,
                    height: 200,
                    enlargeCenterPage: true,
                    aspectRatio: 19 / 9,
                    viewportFraction: 0.8,
                  ),
                  items: imgSlider.map((item) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        image: DecorationImage(
                          image: NetworkImage(item),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
