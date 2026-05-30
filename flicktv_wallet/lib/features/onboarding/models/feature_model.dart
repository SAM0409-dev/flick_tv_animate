import 'package:flutter/material.dart';

/// Data model for a single onboarding feature card.
class FeatureModel {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;

  const FeatureModel({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.iconColor = const Color(0xFF00D26A),
  });
}
