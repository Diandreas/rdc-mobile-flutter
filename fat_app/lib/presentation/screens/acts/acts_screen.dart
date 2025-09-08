import 'package:flutter/material.dart';

class ActsScreen extends StatefulWidget {
  const ActsScreen({Key? key}) : super(key: key);

  @override
  State<ActsScreen> createState() => _ActsScreenState();
}

class _ActsScreenState extends State<ActsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Actes du Chef de l\'État'),
        backgroundColor: const Color(0xFF2E7D32), // Vert
      ),
      body: Center(
        child: const Text('En cours de développement'),
      ),
    );
  }
}
