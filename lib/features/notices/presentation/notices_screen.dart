import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Placeholder until the notices feature lands in commit 3.
class NoticesScreen extends StatelessWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('title'.tr())),
      body: const SizedBox.shrink(),
    );
  }
}
