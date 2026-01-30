import 'package:flutter/material.dart';

class Character {
  final String id;
  final String name;
  final String role; // Peran di film
  final String description;
  final String photoUrl;
  final String affiliation; // Protagonist, Supporting, Antagonist
  final String firstAppearance;
  final String voicedBy;

  Character({
    required this.id,
    required this.name,
    required this.role,
    required this.description,
    required this.photoUrl,
    required this.affiliation,
    required this.firstAppearance,
    required this.voicedBy,
  });

  // =========================
  // JSON → MODEL (TENKI NO KO)
  // =========================
  factory Character.fromJson(Map<String, dynamic> data) {
    return Character(
      id: data['id']?.toString() ?? '0',
      name: data['name'] ?? 'Unknown Character',
      role: data['role'] ?? 'Character',
      description: data['description'] ?? '',
      photoUrl: data['photoUrl'] ?? '',
      affiliation: data['affiliation'] ?? 'Supporting',
      firstAppearance: data['firstAppearance'] ?? 'Tenki no Ko (2019)',
      voicedBy: data['voicedBy'] ?? 'Unknown',
    );
  }

  // =========================
  // WARNA BERDASARKAN PERAN
  // =========================
  Color get affiliationColor {
    switch (affiliation.toLowerCase()) {
      case 'protagonist':
        return Colors.blue;
      case 'supporting':
        return Colors.green;
      case 'antagonist':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  // =========================
  // IKON BERDASARKAN PERAN
  // =========================
  IconData get affiliationIcon {
    switch (affiliation.toLowerCase()) {
      case 'protagonist':
        return Icons.star;
      case 'supporting':
        return Icons.group;
      case 'antagonist':
        return Icons.warning_amber_rounded;
      default:
        return Icons.person;
    }
  }

  // =========================
  // TAMPILAN ROLE
  // =========================
  String get displayRole =>
      role.isEmpty || role == 'Unknown Role' ? 'Character' : role;
}
