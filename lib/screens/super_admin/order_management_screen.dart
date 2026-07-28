import 'package:flutter/material.dart';

class OrderManagementScreen extends StatelessWidget {

  const OrderManagementScreen({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Manage Orders"),
      ),


      body: const Center(

        child: Text(
          "Order Management\n\nView and assign orders here.",
          textAlign: TextAlign.center,
        ),

      ),

    );
  }
}