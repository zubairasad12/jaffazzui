import 'package:flutter/material.dart';
import 'package:uijaffazapp/screens/details_screen.dart';

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({super.key});

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen> {
  int qty1 = 0;
  int qty2 = 0;
  int qty3 = 0;

  @override
  Widget build(BuildContext context) {
    final green = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            /// 🔝 APP BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                 IconButton(
  icon:  const Icon(Icons.arrow_back),
  onPressed: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const DetailsScreen(),
      ),
    );
  },
),

                  const Text(
                    "My Order",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const Icon(Icons.delete_outline),
                ],
              ),
            ),

            const SizedBox(height: 10),

            /// 🧾 ORDER LIST
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  orderItem(
                    image: "assets/images/burger1.png",
                    title: "Cheese Burger",
                    price: "\$2.55",
                    qty: qty1,
                    onAdd: () => setState(() => qty1++),
                    onRemove: () {
                      if (qty1 > 1) setState(() => qty1--);
                    },
                    green: green,
                  ),
                  orderItem(
                    image: "assets/images/pizza.png",
                    title: "Italian Pizza",
                    price: "\$8.24",
                    qty: qty2,
                    onAdd: () => setState(() => qty2++),
                    onRemove: () {
                      if (qty2 > 1) setState(() => qty2--);
                    },
                    green: green,
                  ),
                  orderItem(
                    image: "assets/images/burger2.png",
                    title: "Classic Burger",
                    price: "\$5.10",
                    qty: qty3,
                    onAdd: () => setState(() => qty3++),
                    onRemove: () {
                      if (qty3 > 1) setState(() => qty3--);
                    },
                    green: green,
                  ),
                ],
              ),
            ),

            /// 💰 TOTAL
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const Divider(),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "Total",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "\$18.44",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  /// 🟢 CHECKOUT BUTTON
                  Container(
                    height: 55,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: green,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      "Proceed to Checkout",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🧾 SINGLE ORDER ITEM
  Widget orderItem({
    required String image,
    required String title,
    required String price,
    required int qty,
    required VoidCallback onAdd,
    required VoidCallback onRemove,
    required Color green,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          Image.asset(
            image,
            height: 60,
            width: 60,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove, size: 16),
                        onPressed: onRemove,
                      ),
                      Text(
                        "$qty",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add, size: 16),
                        onPressed: onAdd,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Icon(Icons.favorite_border),
              const SizedBox(height: 20),
              Text(
                price,
                style: TextStyle(
                  color: green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
