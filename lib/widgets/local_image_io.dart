import 'dart:io';
import 'package:flutter/material.dart';

/// Mobile/Desktop implementation using `dart:io` [File] and [Image.file].
Widget buildLocalFileImage(
  String path, {
  required BoxFit fit,
  required Widget Function() onError,
}) {
  final file = File(path);
  return Image.file(
    file,
    fit: fit,
    width: double.infinity,
    height: double.infinity,
    errorBuilder: (context, error, stackTrace) => onError(),
  );
}
