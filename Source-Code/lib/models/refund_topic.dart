import 'package:flutter/material.dart';

/// Represents a single offline refund awareness topic.
class RefundTopic {
  const RefundTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.icon,
    required this.summary,
    required this.keyRights,
    required this.steps,
    required this.example,
  });

  final String id;
  final String title;
  final String category;
  final IconData icon;
  final String summary;
  final List<String> keyRights;
  final List<String> steps;
  final String example;
}
