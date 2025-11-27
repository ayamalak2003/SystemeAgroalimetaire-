import 'package:flutter/material.dart';

class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Communauté Agricole")),
      body: const Center(child: Text("Espace d’échange entre agriculteurs.")),
    );
  }
}
