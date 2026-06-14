import 'package:button_app/ui/iss_control_room/components/control_panel.dart';
import 'package:button_app/ui/iss_control_room/components/cyber_earth.dart';
import 'package:button_app/ui/iss_control_room/components/status_strip.dart';
import 'package:button_app/ui/iss_control_room/view_model.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class IssControlRoomScreen extends ConsumerWidget {
  const IssControlRoomScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final iss = ref.watch(issControlRoomViewModelProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF03080D),
      body: SafeArea(
        child: Stack(
          children: [
            const _RoomGrid(),
            iss.when(
              data: (position) => _LoadedRoom(position: position),
              error: (error, stackTrace) => const _SignalLostRoom(),
              loading: () => const _LoadingRoom(),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadedRoom extends StatelessWidget {
  final dynamic position;

  const _LoadedRoom({required this.position});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const StatusStrip(
          label: 'ORBITAL RESPONSE RECEIVED',
          value: 'LOW EARTH ORBIT CHANNEL OPEN',
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 720;
            final earth = SizedBox(
              height: isWide ? 520 : 380,
              child: CyberEarth(position: position),
            );
            final panel = ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: isWide ? 520 : 430,
              ),
              child: ControlPanel(position: position),
            );

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 7, child: earth),
                  const SizedBox(width: 16),
                  Expanded(flex: 5, child: panel),
                ],
              );
            }

            return Column(
              children: [
                earth,
                const SizedBox(height: 16),
                panel,
              ],
            );
          },
        ),
        const SizedBox(height: 16),
        const StatusStrip(
          label: 'ANSWER ROUTED TO LOW EARTH ORBIT',
          value: 'ISS HAS ENTERED THE CHAT',
        ),
      ],
    );
  }
}

class _LoadingRoom extends StatelessWidget {
  const _LoadingRoom();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: StatusStrip(
        label: 'CONNECTING TO ORBITAL TERMINAL',
        value: 'TRACKING ISS...',
      ),
    );
  }
}

class _SignalLostRoom extends StatelessWidget {
  const _SignalLostRoom();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(18),
        child: StatusStrip(
          label: 'SIGNAL LOST',
          value: 'THE ROOM IS STILL PRETENDING THIS IS CLASSIFIED',
        ),
      ),
    );
  }
}

class _RoomGrid extends StatelessWidget {
  const _RoomGrid();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _RoomGridPainter(),
      child: const SizedBox.expand(),
    );
  }
}

class _RoomGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0E2D36).withValues(alpha: 0.5)
      ..strokeWidth = 1;

    for (var x = 0.0; x < size.width; x += 34) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    for (var y = 0.0; y < size.height; y += 34) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const StatusStrip(
            label: 'ORBITAL RESPONSE RECEIVED',
            value: 'LOW EARTH ORBIT CHANNEL OPEN',
          ),
          const SizedBox(height: 16),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 720;
                final earth = CyberEarth(position: position);
                final panel = ControlPanel(position: position);

                if (isWide) {
                  return Row(
                    children: [
                      Expanded(flex: 7, child: earth),
                      const SizedBox(width: 16),
                      Expanded(flex: 5, child: panel),
                    ],
                  );
                }

                return Column(
                  children: [
                    Expanded(flex: 6, child: earth),
                    const SizedBox(height: 16),
                    Expanded(flex: 5, child: panel),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          const StatusStrip(
            label: 'ANSWER ROUTED TO LOW EARTH ORBIT',
            value: 'ISS HAS ENTERED THE CHAT',
          ),
        ],
      ),
    );
  }
}

class _LoadingRoom extends StatelessWidget {
  const _LoadingRoom();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: StatusStrip(
        label: 'CONNECTING TO ORBITAL TERMINAL',
        value: 'TRACKING ISS...',
      ),
    );
  }
}

class _SignalLostRoom extends StatelessWidget {
  const _SignalLostRoom();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: StatusStrip(
        label: 'SIGNAL LOST',
        value: 'THE ROOM IS STILL PRETENDING THIS IS CLASSIFIED',
      ),
    );
  }
}

class _RoomGrid extends StatelessWidget {
  const _RoomGrid();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _RoomGridPainter(),
      child: const SizedBox.expand(),
    );
  }
}

class _RoomGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0E2D36).withValues(alpha: 0.5)
      ..strokeWidth = 1;

    for (var x = 0.0; x < size.width; x += 34) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    for (var y = 0.0; y < size.height; y += 34) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
