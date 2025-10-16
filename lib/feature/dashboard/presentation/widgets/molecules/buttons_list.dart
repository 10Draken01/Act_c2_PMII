import 'package:actividad_1_c2/feature/dashboard/presentation/widgets/atoms/custom_button.dart';
import 'package:flutter/material.dart';

class ButtonsList extends StatelessWidget {
  const ButtonsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade200, Colors.purple.shade200],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          CustomButton(),
          const Spacer(),
          CustomButton(),
          const Spacer(),
          CustomButton(),
        ],
      ),
    );
  }
}
