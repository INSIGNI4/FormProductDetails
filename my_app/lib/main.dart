import 'package:flutter/material.dart';
import 'screens/user_form_screen.dart';
import 'screens/product_form_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,

        useMaterial3: true, // Modern Material design
      ),
      home: const HomePage(), // We'll create this screen next
    );
  }
}




class HomePage extends StatelessWidget {
  const HomePage({super.key});



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        backgroundColor: Colors.blueAccent,
      ),


      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: () {Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const UserFormScreen()),
                );
              },
              child: const Text('Go to User Page'),
            ),


            const SizedBox(height: 20),
            ElevatedButton(onPressed: () {Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const ProductFormScreen()),
                );
              },
              child: const Text('Go to Product Page'),
            ),
          ],
        ),
      ),
    );
  }
}
