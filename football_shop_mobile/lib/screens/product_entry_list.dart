import 'package:flutter/material.dart';
import 'package:football_shop_mobile/models/product_entry.dart';
import 'package:football_shop_mobile/widgets/left_drawer.dart';
import 'package:football_shop_mobile/widgets/product_card.dart';
import 'package:football_shop_mobile/widgets/product_entry_card.dart';
import 'package:provider/provider.dart';
import 'package:pbp_django_auth/pbp_django_auth.dart';
import 'package:football_shop_mobile/screens/product_detail.dart';

class ProductEntryListPage extends StatefulWidget {
  final bool isMyProduct;

  const ProductEntryListPage({super.key, this.isMyProduct = false});

  @override
  State<ProductEntryListPage> createState() => _ProductEntryListPageState();
}

class _ProductEntryListPageState extends State<ProductEntryListPage> {
  Future<List<ProductEntry>> fetchProducts(CookieRequest request) async {
    // TODO: Replace the URL with your app's URL and don't forget to add a trailing slash (/)!
    // To connect Android emulator with Django on localhost, use URL http://10.0.2.2/
    // If you using chrome,  use URL http://localhost:8000
    String url;
    if (widget.isMyProduct) {
      url = 'http://localhost:8000/my-json/';
    } else {
      url = 'http://localhost:8000/json/';
    }
    final response = await request.get(url);

    // Decode response to json format
    var data = response;

    // Convert json data to NewsEntry objects
    List<ProductEntry> listProduct = [];
    for (var d in data) {
    if (d != null && d is Map<String, dynamic>) {
      // 1. Ambil fields (data utama produk)
      var fields = d['fields'] as Map<String, dynamic>;
      
      // 2. Tambahkan 'id' (UUID) dari kunci 'pk'
      // Model Dart mengharapkan 'id', Django Serializer memberikannya sebagai 'pk'.
      fields['id'] = d['pk']; 
      
      // 3. Tambahkan 'user_id' dari fields (jika ada) atau atur ke null
      // Perlu diingat: jika Django serializer mengirim user ID di 'fields', 
      // pastikan penamaan kunci sesuai dengan yang diharapkan oleh ProductEntry.fromJson (yaitu 'user_id').
      if (fields.containsKey('user')) {
          fields['user_id'] = fields['user'];
          fields.remove('user'); // Hapus kunci 'user' lama
      }
      
      // 4. Konversi fields yang sudah diperbaiki ke model Dart
      listProduct.add(ProductEntry.fromJson(fields));
    }
  }
  return listProduct;
}

  @override
  Widget build(BuildContext context) {
    final request = context.watch<CookieRequest>();
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isMyProduct ? 'My Products' : 'Product Entry List'),
      ),
      drawer: const LeftDrawer(),
      body: FutureBuilder(
        future: fetchProducts(request),
        builder: (context, AsyncSnapshot snapshot) {
          if (snapshot.data == null) {
            return const Center(child: CircularProgressIndicator());
          } else {
            if (!snapshot.hasData) {
              return const Column(
                children: [
                  Text(
                    'There are no products in football shop yet.',
                    style: TextStyle(fontSize: 20, color: Color(0xff59A5D8)),
                  ),
                  SizedBox(height: 8),
                ],
              );
            } else {
              return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (_, index) => ProductEntryCard(
                  product: snapshot.data![index],
                  onTap: () {
                    // Show a snackbar when news card is clicked
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProductDetailPage(product: snapshot.data![index]),
                      ),
                    );
                  },
                ),
              );
            }
          }
        },
      ),
    );
  }
}
