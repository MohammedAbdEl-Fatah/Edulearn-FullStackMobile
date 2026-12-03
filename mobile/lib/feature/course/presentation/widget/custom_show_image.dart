import 'dart:io';

import 'package:flutter/material.dart';

class CustomShowImage extends StatelessWidget {
  const CustomShowImage({super.key, required File? thumbnailImage})
    : _thumbnailImage = thumbnailImage;

  final File? _thumbnailImage;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.file(_thumbnailImage!, fit: BoxFit.cover),
    );
  }
}
