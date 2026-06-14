import 'package:button_app/model/iss/model.dart';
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
              data: (state) => _LoadedRoom(
                position: state.position,
                onReload: () {
                  ref.read(issControlRoomViewModelProvider.notifier).reload();
                },
              ),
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
  final IssPosition position;
  final VoidCallback onReload;

  const _LoadedRoom({required this.position, required this.onReload});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        StatusStrip(
          label: 'ORBITAL RESPONSE RECEIVED',
          value: 'LOW EARTH ORBIT CHANNEL OPEN',
          trailing: _ReloadButton(onPressed: onReload),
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
              constraints: BoxConstraints(minHeight: isWide ? 520 : 430),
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

            return Column(children: [earth, const SizedBox(height: 16), panel]);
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

class _ReloadButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _ReloadButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: 40,
      child: IconButton(
        tooltip: 'Reload ISS position',
        padding: EdgeInsets.zero,
        style: IconButton.styleFrom(
          foregroundColor: const Color(0xFF7CF7D4),
          side: const BorderSide(color: Color(0xFF00E5FF), width: 1.2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        ),
        onPressed: onPressed,
        icon: const Icon(Icons.refresh),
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
