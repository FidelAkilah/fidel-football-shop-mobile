import 'package:flutter/material.dart';
import 'package:football_shop_mobile/screens/menu.dart';
import 'package:football_shop_mobile/screens/productentry_form.dart';
import 'package:football_shop_mobile/screens/product_entry_list.dart';

// Tambahkan import yang diperlukan untuk fitur logout
import 'package:pbp_django_auth/pbp_django_auth.dart'; 
import 'package:provider/provider.dart';
import 'package:football_shop_mobile/screens/login.dart'; 

class LeftDrawer extends StatelessWidget {
  const LeftDrawer({super.key});

  // Karena ini StatelessWidget, kita buat fungsi async untuk logout
  Future<void> _handleLogout(BuildContext context) async {
    // Ambil CookieRequest dari Provider
    final request = context.read<CookieRequest>();

    // TODO: Ganti URL dengan URL yang benar (10.0.2.2 jika Android Emulator)
    final response = await request.logout("http://localhost:8000/auth/logout/"); 
    
    String message = response["message"];

    if (context.mounted) {
      if (response['status']) {
        String uname = response["username"];
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("$message See you again, $uname."),
        ));
        // Ganti halaman ke halaman login setelah logout berhasil
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(message),
            ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.sports_soccer,
                  size: 50.0,
                  color: Colors.white,
                ),
                SizedBox(height: 10),
                Text(
                  'Football Shop',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Your favorite football gear store!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text('Home Page'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => MyHomePage(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.add_box_outlined),
            title: const Text('Add Product'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductEntryFormPage(),
                ),
              );
            },
          ),
          ListTile(
              leading: const Icon(Icons.format_list_bulleted), // Icon yang lebih sesuai untuk list
              title: const Text('Product List'),
              onTap: () {
                  // Route to news list page
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ProductEntryListPage()),
                  );
              },
          ),
          
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () {
              // Panggil fungsi logout yang telah kita definisikan
              _handleLogout(context); 
            },
          ),
        ],
      ),
    );
  }
}