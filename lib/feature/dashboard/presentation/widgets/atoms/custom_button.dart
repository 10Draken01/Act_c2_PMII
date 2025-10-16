
import 'dart:math';

import 'package:flutter/material.dart';

class CustomButton extends StatefulWidget {

  const CustomButton({
    super.key,
  });

  @override
  _CustomButtonState createState() => _CustomButtonState();
}



class _CustomButtonState extends State<CustomButton> {
  Color _backgroundColor = Colors.blue;
  void _onPressed(){
    setState(() {
      _backgroundColor = Color.fromARGB(Random().nextInt(256), Random().nextInt(256), Random().nextInt(256), Random().nextInt(256));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: _backgroundColor,
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        textStyle: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
      ),
      onPressed: _onPressed,
      child: const Icon(Icons.color_lens, color: Colors.white,),
    ),
    );
  }
}