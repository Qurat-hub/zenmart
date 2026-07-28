import 'package:flutter/material.dart';

import 'create_vendor_screen.dart';


class VendorManagementScreen extends StatelessWidget {

  const VendorManagementScreen({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Manage Vendors"),
      ),


      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Vendor Management",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),


            const SizedBox(height: 10),


            const Text(
              "Create vendor accounts and assign shops.",
              style: TextStyle(
                fontSize: 16,
              ),
            ),


            const SizedBox(height: 30),


            SizedBox(

              width: double.infinity,

              child: ElevatedButton.icon(

                icon: const Icon(Icons.person_add),

                label: const Text(
                  "Create Vendor",
                ),


                onPressed: () {

                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder: (_) =>
                      const CreateVendorScreen(),

                    ),

                  );

                },

              ),

            ),


          ],

        ),

      ),

    );

  }
}