import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'package:go_router/go_router.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      
appBar: AppBar(
  title: const Text("Carrito 🛒"),

  leading: IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () {
      context.go('/home'); // ✅ vuelve a la pantalla anterior
    },
  ),
),


      body: cart.items.isEmpty
          ? const Center(child: Text("Carrito vacío 😢"))
          : Column(
              children: [

                // LISTA
                Expanded(
                  child: ListView(
                    children: cart.items.values.map((item) {
                      return Card(
                        margin: const EdgeInsets.all(10),
                        child: ListTile(
                          leading: Image.network(
                            item.product.image,
                            width: 50,
                          ),
                          title: Text(item.product.name),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("\$${item.product.price}"),

                              // 🔢 CONTROLES
                              Row(
                                children: [

                                  IconButton(
                                    icon: const Icon(Icons.remove),
                                    onPressed: () {
                                      cart.removeOne(item.product.id);
                                    },
                                  ),

                                  Text("${item.quantity}"),

                                  IconButton(
                                    icon: const Icon(Icons.add),
                                    onPressed: () {
                                      cart.add(item.product);
                                    },
                                  ),
                                ],
                              )
                            ],
                          ),

                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () {
                              cart.removeAll(item.product.id);
                            },
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // TOTAL + BOTÓN
                Container(
                  padding: const EdgeInsets.all(20),
                  width: double.infinity,
                  color: Colors.grey[200],
                  child: Column(
                    children: [

                      Text(
                        "Total: \$${cart.total}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      ElevatedButton(
                        onPressed: () {
                          cart.clear();

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Compra realizada ✅"),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                        child: const Text("Finalizar compra"),
                      )
                    ],
                  ),
                )
              ],
            ),
    );
  }
}