import 'package:button_app/model/iss/model.dart';
import 'package:flutter/material.dart';

class ControlPanel extends StatelessWidget {
  final IssPosition position;

  const ControlPanel({super.key, required this.position});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFF07141C).withValues(alpha: 0.92),
        border: Border.all(color: const Color(0xFF00E5FF), width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'ISS LIVE TELEMETRY',
              style: TextStyle(
                color: Color(0xFF7CF7D4),
                fontSize: 24,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 24),
            _Metric(label: 'LAT', value: position.latitude.toStringAsFixed(4)),
            _Metric(label: 'LON', value: position.longitude.toStringAsFixed(4)),
            _Metric(
              label: 'ALT',
              value: '${position.altitude.toStringAsFixed(1)} km',
            ),
            _Metric(
              label: 'VEL',
              value: '${position.velocity.toStringAsFixed(0)} km/h',
            ),
            _Metric(label: 'VIS', value: position.visibility.toUpperCase()),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final String label;
  final String value;

  const _Metric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          SizedBox(
            width: 64,
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF00E5FF),
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: Color(0xFFFFFFFF),
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
