import 'package:flutter/material.dart';

import '../../domain/enums/character_gender.dart';
import '../../domain/enums/character_status.dart';

class CharacterDetailInfo extends StatelessWidget {
  final int id;
  final String name;
  final CharacterStatus status;
  final String species;
  final CharacterGender gender;
  final String origin;
  final String location;

  const CharacterDetailInfo({
    super.key,
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.origin,
    required this.location,
  });

  String get _summary =>
      '$name es un personaje $species con estado ${status.label} y genero ${gender.label}.';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.circle, size: 10, color: status.color),
              const SizedBox(width: 6),
              Text(
                status.label,
                style: TextStyle(
                  color: status.color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.grey.shade200),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                children: [
                  _InfoRow(label: 'Especie', value: species),
                  _InfoRow(label: 'Genero', value: gender.label),
                  _InfoRow(label: 'Origen', value: origin),
                  _InfoRow(label: 'Ultima ubicacion', value: location),
                  _InfoRow(label: 'ID', value: id.toString()),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Resumen',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            _summary,
            style: const TextStyle(color: Colors.black87, height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
