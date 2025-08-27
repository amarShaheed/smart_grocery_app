// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/cart_provider.dart';

// class CartScreen extends StatelessWidget {
//   const CartScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final cartProvider = Provider.of<CartProvider>(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("My Cart"),
//       ),
//       body: cartProvider.cartItems.isEmpty
//           ? const Center(
//               child: Text("Your cart is empty"),
//             )
//           : Column(
//               children: [
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: cartProvider.cartItems.length,
//                     itemBuilder: (context, index) {
//                       final item = cartProvider.cartItems[index];
//                       return ListTile(
//                         leading: Image.asset(item.imagePath, width: 50, height: 50),
//                         title: Text(item.name),
//                         subtitle: Text("\$${item.price.toStringAsFixed(2)}"),
//                         trailing: IconButton(
//                           icon: const Icon(Icons.remove_circle),
//                           onPressed: () {
//                             cartProvider.removeFromCart(item);
//                           },
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "Total: \$${cartProvider.totalPrice.toStringAsFixed(2)}",
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       ElevatedButton(
//                         onPressed: () {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(content: Text("Checkout not implemented yet")),
//                           );
//                         },
//                         child: const Text("Checkout"),
//                       ),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../models/cart.dart';   // ✅ correct path
// import '../models/product.dart'; // ✅ correct path
// import 'package:provider/provider.dart';
// import 'package:smart_grocery_app/providers/cart_provider.dart';

// class CartScreen extends StatefulWidget {
//   @override
//   _CartScreenState createState() => _CartScreenState();
// }

// class _CartScreenState extends State<CartScreen> {
//   @override
//   Widget build(BuildContext context) {
//    var items = Provider.of<CartProvider>(context).cartItems;


//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("My Cart"),
//         backgroundColor: Colors.green,
//       ),
//       body: items.isEmpty
//           ? const Center(child: Text("Your cart is empty"))
//           : ListView.builder(
//               itemCount: items.length,
//               itemBuilder: (context, index) {
//                 Product product = items[index];
//                 return ListTile(
//                   title: Text(product.name),
//                   subtitle: Text("₹${product.price}"),
//                   trailing: IconButton(
//                     icon: const Icon(Icons.remove_circle, color: Colors.red),
//                     onPressed: () {
//                       setState(() {
//                        Provider.of<CartProvider>(context, listen: false).removeFromCart(product);

//                       });
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(content: Text("${product.name} removed from cart")),
//                       );
//                     },
//                   ),
//                 );
//               },
//             ),
//       bottomNavigationBar: Container(
//         padding: const EdgeInsets.all(16),
//        Text(
//   "Some Text",
//   style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// )
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import '../models/product.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatefulWidget {
  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    var items = Provider.of<CartProvider>(context).cartItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Cart"),
        backgroundColor: Colors.green,
      ),
      body: items.isEmpty
          ? const Center(child: Text("Your cart is empty"))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                Product product = items[index];
                return ListTile(
                  title: Text(product.name),
                  subtitle: Text("₹${product.price}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.remove_circle, color: Colors.red),
                    onPressed: () {
                      Provider.of<CartProvider>(context, listen: false)
                          .removeFromCart(product);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("${product.name} removed from cart")),
                      );
                    },
                  ),
                );
              },
            ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.green[100],
        child: const Text(
          "Checkout",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
