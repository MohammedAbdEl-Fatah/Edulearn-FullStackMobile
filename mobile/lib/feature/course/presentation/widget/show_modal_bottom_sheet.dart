import 'package:flutter/material.dart';

class CustomConfirmBottomSheet extends StatelessWidget {
  const CustomConfirmBottomSheet({
    super.key,
    required this.title,
    required this.message,
  });

  final String title;
  final String message;

  static Future<bool?> show({
    required BuildContext context,
    required String title,
    required String message,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      builder: (context) => CustomConfirmBottomSheet(
        title: title,
        message: message,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text('No'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('Yes'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}