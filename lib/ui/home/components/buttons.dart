import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

class HomeButtons extends HookWidget {
  const HomeButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final isRobot = useState<bool?>(null);
    final msg = useState('');
    final canUse = isRobot.value == false;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: Text(
                msg.value.isEmpty ? ' ' : msg.value,
                key: ValueKey(msg.value),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w800,
                  color: canUse
                      ? const Color(0xFF0F8A5F)
                      : const Color(0xFFC43D35),
                ),
              ),
            ),
            const SizedBox(height: 28),
            DecoratedBox(
              decoration: BoxDecoration(
                color: const Color(0xFFFFFBF3),
                border: Border.all(color: const Color(0xFF2D3142), width: 3),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Text(
                      'ロボットですか？',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF2D3142),
                      ),
                    ),
                    const SizedBox(height: 22),
                    _RowButton(isRobot: isRobot, msg: msg),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RowButton extends StatelessWidget {
  final ValueNotifier<bool?> isRobot;
  final ValueNotifier<String> msg;

  const _RowButton({required this.isRobot, required this.msg});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _AnswerButton(
            label: 'はい',
            backgroundColor: const Color(0xFFFFE1DD),
            borderColor: const Color(0xFFC43D35),
            textColor: const Color(0xFF85251F),
            onPressed: () {
              isRobot.value = true;
              msg.value = '使えません';
            },
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _AnswerButton(
            label: 'いいえ',
            backgroundColor: const Color(0xFFDDF6EC),
            borderColor: const Color(0xFF0F8A5F),
            textColor: const Color(0xFF095F41),
            onPressed: () async {
              isRobot.value = false;
              msg.value = '使えます';
              await Future<void>.delayed(const Duration(milliseconds: 700));
              if (context.mounted) {
                context.go('/iss-control-room');
              }
            },
          ),
        ),
      ],
    );
  }
}

class _AnswerButton extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final VoidCallback onPressed;

  const _AnswerButton({
    required this.label,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 58,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          side: BorderSide(color: borderColor, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        ),
        onPressed: onPressed,
        child: Text(label),
      ),
    );
  }
}
