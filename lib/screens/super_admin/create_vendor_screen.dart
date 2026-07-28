import 'package:flutter/material.dart';

class CreateVendorScreen extends StatefulWidget {
  const CreateVendorScreen({super.key});

  @override
  State<CreateVendorScreen> createState() => _CreateVendorScreenState();
}


class _CreateVendorScreenState extends State<CreateVendorScreen> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;
  bool isLoading = false;


  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }


  Future<void> createVendor() async {

    if (!_formKey.currentState!.validate()) return;


    setState(() {
      isLoading = true;
    });


    try {

      // TODO:
      // Connect Firebase Cloud Function here
      //
      // await FirebaseFunctions.instance
      //     .httpsCallable('createVendor')
      //     .call({
      //       "name": nameController.text.trim(),
      //       "email": emailController.text.trim(),
      //       "phone": phoneController.text.trim(),
      //       "password": passwordController.text.trim(),
      //     });


      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Vendor created successfully",
          ),
        ),
      );


      Navigator.pop(context);


    } catch(e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );

    }
    finally {

      setState(() {
        isLoading = false;
      });

    }
  }



  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Create Vendor",
        ),
      ),


      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),


        child: Form(

          key: _formKey,


          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,


            children: [


              const Text(
                "Vendor Information",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),


              const SizedBox(height: 20),



              TextFormField(

                controller: nameController,

                decoration: const InputDecoration(
                  labelText: "Vendor Name",
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),


                validator: (value) {

                  if(value == null || value.isEmpty){

                    return "Enter vendor name";

                  }

                  return null;

                },

              ),



              const SizedBox(height: 16),



              TextFormField(

                controller: emailController,

                keyboardType: TextInputType.emailAddress,

                decoration: const InputDecoration(
                  labelText: "Email",
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),


                validator: (value){

                  if(value == null ||
                      !value.contains("@")){

                    return "Enter valid email";

                  }

                  return null;

                },

              ),



              const SizedBox(height: 16),



              TextFormField(

                controller: phoneController,

                keyboardType: TextInputType.phone,

                decoration: const InputDecoration(
                  labelText: "Phone",
                  prefixIcon: Icon(Icons.phone_outlined),
                  border: OutlineInputBorder(),
                ),

              ),



              const SizedBox(height: 16),



              TextFormField(

                controller: passwordController,

                obscureText: obscurePassword,


                decoration: InputDecoration(

                  labelText: "Password",

                  prefixIcon:
                  const Icon(Icons.lock_outline),


                  suffixIcon: IconButton(

                    icon: Icon(
                      obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),


                    onPressed: (){

                      setState(() {

                        obscurePassword =
                        !obscurePassword;

                      });

                    },

                  ),


                  border:
                  const OutlineInputBorder(),

                ),


                validator: (value){

                  if(value == null ||
                      value.length < 6){

                    return "Password must be 6 characters";

                  }

                  return null;

                },

              ),



              const SizedBox(height: 30),



              SizedBox(

                width: double.infinity,


                child: ElevatedButton(

                  onPressed:
                  isLoading
                      ? null
                      : createVendor,


                  child: isLoading

                      ? const CircularProgressIndicator()

                      : const Text(
                    "Create Vendor",
                  ),

                ),

              ),


            ],

          ),

        ),

      ),

    );

  }
}