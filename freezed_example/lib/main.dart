import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:freezed_example/models/location.dart';
import 'package:freezed_example/models/user.dart';

void main() {
  const user = User(
    name: 'User A',
    age: 30,
    locations: [Location(zipcode: '59601')],
  );
  final userJson = const JsonEncoder.withIndent('  ').convert(user.toJson());

  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Freezed Example')),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: SelectableText(
              userJson,
              style: const TextStyle(fontFamily: 'monospace'),
            ),
          ),
        ),
      ),
    ),
  );
}
