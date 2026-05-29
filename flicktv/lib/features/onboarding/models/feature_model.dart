import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

/// Data model for feature cards
class FeatureModel extends Equatable {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureModel({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  List<Object?> get props => [icon, title, subtitle];
}