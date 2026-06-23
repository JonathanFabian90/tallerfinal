import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../data/products_data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String busqueda = "";

  @override
  Widget build(BuildContext context) {

    // FILTRO POR BUSQUEDA
    
final productosFiltrados = products.where((p) {

  final coincideNombre =
      p.name.toLowerCase().contains(busqueda.toLowerCase());

  final coincideCategoria =
      p.category.toLowerCase().contains(busqueda.toLowerCase());

  return coincideNombre || coincideCategoria;

}).toList();


    return Scaffold(
      backgroundColor: const Color(0xFFFFE5E0),

      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("Tienda deportiva People Plays"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              context.go('/cart');
            },
          )
        ],
      ),

      // ✅ NUEVO BODY CON BUSQUEDA
      body: Column(
        children: [

          // 🔍 BARRA DE BUSQUEDA
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  busqueda = value;
                });
              },
              decoration: InputDecoration(
                hintText: "Buscar zapatos...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 🧱 GRID
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),

              itemCount: productosFiltrados.length,

              itemBuilder: (_, i) {
                final p = productosFiltrados[i];

                return GestureDetector(
                  onTap: () => context.go('/product/${p.id}'),

                  child: Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        SizedBox(
                          height: 130,
                          width: double.infinity,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            child: Image.network(
                              p.image,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            children: [
                              Text(
                                p.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              Text(
                                "\$${p.price}",
                                style: const TextStyle(color: Colors.green),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
