import 'package:flutter/material.dart';
import 'package:uijaffazapp/homepage.dart';
import 'package:uijaffazapp/screens/my_order_screen.dart';

class PizzaDetailscreen extends StatefulWidget {
  const PizzaDetailscreen({super.key});

  @override
  State<PizzaDetailscreen> createState() => _PizzaDetailscreenState();
}

class _PizzaDetailscreenState extends State<PizzaDetailscreen> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final green = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const HomeScreen()),
                      );
                    },
                  ),
                  const Text(
                    "Details",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const Icon(Icons.more_horiz),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Image.asset(
              'assets/images/pizza.png',
              height: 180,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 12),
            const SizedBox(height: 16),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "",
                        style: TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Crispy Pizza",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "\$2.55",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: green,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: const [
                          Icon(Icons.star, color: Colors.green, size: 18),
                          SizedBox(width: 4),
                          Text("5.0"),
                          SizedBox(width: 6),
                          Text(
                            "(2.5k Reviews)",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        "Description",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "In a bowl, mix ground beef, egg, onion, bread crumbs, "
                        "Worcestershire, garlic, 1/2 teaspoon salt, and 1/4 teaspoon pepper "
                        "until well blended. Divide mixture into four equal portions and "
                        "shape each into a patty about 4 inches wide.\n\n"
                        "Lay burgers on a oiled barbecue grill or solid bed of hot coals "
                        "and cook burgers until no longer pink inside, turning once, about "
                        "5 minutes per side. Remove from grill.\n\n"
                        "Lay buns cut side down on grill and cook until lightly toasted, "
                        "30 seconds to 1 minute. Spread mayonnaise and ketchup on bun bottoms. "
                        "Add lettuce, tomato, burger, onion, and salt and pepper to taste.",
                        style: TextStyle(color: Colors.grey, height: 1.4),
                      ),

                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove),
                                  onPressed: () {
                                    if (quantity > 1) {
                                      setState(() => quantity--);
                                    }
                                  },
                                ),
                                Text(
                                  "$quantity",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.add),
                                  onPressed: () {
                                    setState(() => quantity++);
                                  },
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: const [
                              Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 18,
                              ),
                              SizedBox(width: 6),
                              Text("Free Shipping"),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      Row(
                        children: [
                          Container(
                            height: 45,
                            width: 45,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: green),
                            ),
                            child: Icon(Icons.shopping_bag, color: green),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: InkWell(
                              borderRadius: BorderRadius.circular(16),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const MyOrderScreen(),
                                  ),
                                );
                              },
                              child: Container(
                                height: 45,
                                decoration: BoxDecoration(
                                  color: green,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Center(
                                  child: Text(
                                    "Place Order",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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
