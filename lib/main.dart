import 'package:flutter/material.dart';
import 'services/api.dart';

void main() => runApp(const SouqGateApp());

class SouqGateApp extends StatelessWidget {
  const SouqGateApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SouqGate',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const ProductsPage(),
    );
  }
}

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});
  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  late Future<List<Product>> _future;

  @override
  void initState() {
    super.initState();
    _future = Api.create().then((api) => api.products());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SouqGate Products')),
      body: FutureBuilder<List<Product>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Error: ${snap.error}', textAlign: TextAlign.center),
              ),
            );
          }
          final items = snap.data ?? const [];
          if (items.isEmpty) {
            return const Center(child: Text('No products'));
          }
          return ListView.separated(
            itemCount: items.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final p = items[i];
              return ListTile(
                title: Text(p.name),
                trailing: Text('\$${p.price}'),
                leading: CircleAvatar(child: Text(p.id.toString())),
              );
            },
          );
        },
      ),
    );
  }
}
