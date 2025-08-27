// import 'package:flutter/material.dart';
// import '../data/products.dart';

// class ProductListScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Grocery Products"),
//         backgroundColor: Colors.green,
//       ),
//       body: ListView.builder(
//         itemCount: products.length,
//         itemBuilder: (context, index) {
//           final product = products[index];
//           return Card(
//             margin: EdgeInsets.all(8),
//             child: ListTile(
//               leading: Image.network(product.imagePath, width: 60, height: 60),
//               title: Text(product.name),
//               subtitle: Text("\$${product.price.toStringAsFixed(2)}"),
//               trailing: ElevatedButton(
//                 onPressed: () {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(content: Text("${product.name} added to cart")),
//                   );
//                 },
//                 style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
//                 // child: Text("Add"),
//                  child: const Text("Add to Cart"),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'cart.dart';
// import '../product.dart';

// class ProductsScreen extends StatelessWidget {
//   final List<Map<String, dynamic>> products = [
//     {"name": "Apples", "price": 100},
//     {"name": "Bananas", "price": 60},
//     {"name": "Milk", "price": 50},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Products"),
//         backgroundColor: Colors.green,
//       ),
//       body: ListView.builder(
//         itemCount: products.length,
//         itemBuilder: (context, index) {
//           var product = products[index];
//           return ListTile(
//             title: Text(product["name"]),
//             subtitle: Text("₹${product["price"]}"),
//             trailing: ElevatedButton(
//               onPressed: () {
//                 Cart.addToCart(product);
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text("${product["name"]} added to cart")),
//                 );
//               },
//               child: const Text("Add to Cart"),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class ProductsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {"name": "Apples", "price": 100, "image": "assets/images/download.jpeg"},
    {"name": "Bananas", "price": 60, "image": "assets/images/banana.jpeg"},
    {"name": "Milk", "price": 50, "image": "assets/images/milk.jpeg"},
    {"name": "bread", "price": 50, "image": "assets/images/bread image.jpeg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          var product = products[index];
          return ListTile(
            leading: Image.asset(
              product["image"],
              width: 50,
              height: 50,
            ),
            title: Text(product["name"]),
            subtitle: Text("₹${product["price"]}"),
            trailing: ElevatedButton(
              onPressed: () {
                final newProduct = Product(
                  name: product["name"],
                  price: product["price"].toDouble(),
                  imagePath: product["image"],
                  description: product["description"], // added
                );

                // Add to cart using Provider
                Provider.of<CartProvider>(context, listen: false)
                    .addToCart(newProduct);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("${product["name"]} added to cart")),
                );
              },
              child: const Text("Add to Cart"),
            ),
          );
        },
      ),
    );
  }
}
