import 'package:actividad_1_c2/feature/dashboard/presentation/widgets/atoms/custom_card.dart';
import 'package:actividad_1_c2/feature/dashboard/presentation/widgets/molecules/buttons_list.dart';
import 'package:actividad_1_c2/feature/dashboard/presentation/widgets/molecules/cards_list.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Center(child: Text('Dashboard'))),
      body: Column(
        children: [
          CardsList(),
          ButtonsList()
        ],
      )
    );
  }
}
