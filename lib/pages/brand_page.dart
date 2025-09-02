import 'package:bon_assignment/utils/show_snackbar.dart';
import 'package:flutter/material.dart';

class BrandPage extends StatelessWidget {
  const BrandPage({super.key});

  @override
  Widget build(BuildContext context) {
    final brands = ["Amazon", "Flipkart", "Myntra", "Zomato", "Swiggy"];

    return Scaffold(
      appBar: AppBar(title: const Text("Choose a Brand")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: brands.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.grey,
                child: Text(
                  brands[index][0],
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(brands[index]),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                showSnackBar(context, 'Selected: ${brands[index]}');
              },
            ),
          );
        },
      ),
    );
  }
}
