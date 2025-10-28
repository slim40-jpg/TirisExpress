import 'package:flutter/material.dart';

PreferredSizeWidget customAppBar(String title) {
  return AppBar(
    title: Row(
      children: [
        Image.asset(
          'assets/images/logo.jpg',
          height: 30,
          fit: BoxFit.contain,
        ),
        SizedBox(width: 10),
        Text(title),
      ],
    ),
    backgroundColor: Colors.orange,
  );
}
