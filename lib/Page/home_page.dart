import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:project_test/Page/Cart/cart_provider.dart';
import 'package:project_test/Page/page_all.dart';
import 'package:project_test/Page/promottion.dart';
import 'package:project_test/Page/NewProduct.dart';
import 'package:project_test/Page/Cart/cart_page.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: const [
            CartPortion(),
            SearchPortion(),
            Expanded(child: CategoryPortion()),
          ],
        ),
      ),
    );
  }
}


class SearchPortion extends StatelessWidget {
  const SearchPortion({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                  fillColor: Colors.grey.shade300,
                  filled: true,
                  prefixIcon: const Icon(Icons.search),
                  hintText: "Search ",
                  hintStyle: const TextStyle(fontSize: 15, color: Colors.black54),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () {},
            child: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Icon(Icons.filter, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}


class CartPortion extends StatelessWidget {
  const CartPortion({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context); // ✅ Access cart provider

    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Welcome To",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 1,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartPage()),
                  );
                },
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.shopping_cart,
                          color: Colors.black, size: 25),
                    ),

                    // 🔔 Notification Badge
                    // 🔔 Notification Badge
                    if (cart.totalItemsCount > 0)
                      Positioned(
                        right: -2,
                        top: -2,
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            "${cart.totalItemsCount}",   // ✅ now shows total quantity
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                  ],
                ),
              ),
            ],
          ),








          const SizedBox(height: 8),

          // Logo + Title
          Row(
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.green,
                  image: const DecorationImage(
                    image: NetworkImage(
                        "https://i.pinimg.com/originals/f3/15/8a/f3158a0e2e7096eb0cfe7186ce4c6652.gif"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 40),
              const Text(
                "V ANIME",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


class CategoryPortion extends StatefulWidget {
  const CategoryPortion({super.key});

  @override
  State<CategoryPortion> createState() => _CategoryPortionState();
}

class _CategoryPortionState extends State<CategoryPortion> {
  int selection = 0;

  final List<String> categories = [
    "ALL",
    "PROMOTION",
    "NEW",
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Tabs
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories.asMap().entries.map((entry) {
                int index = entry.key;
                String category = entry.value;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selection = index;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Column(
                      children: [
                        Text(
                          category,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: selection == index
                                ? Colors.green
                                : Colors.black,
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 5),
                          height: 3,
                          width: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: selection == index
                                ? Colors.green
                                : Colors.transparent,
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Expanded(child: _buildCategoryContent()),
      ],
    );
  }

  Widget _buildCategoryContent() {
    switch (selection) {
      case 0:
        return const PageAll();
      case 1:
        return const Promotion();
      case 2:
        return const NewProduct();
      default:
        return const Center(child: Text("No Data"));
    }
  }
}
