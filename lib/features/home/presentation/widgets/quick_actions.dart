import 'package:apex_one/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: _QuickActionButton(
            icon: Icons.north_east_rounded,
            label: 'Transferir',
          ),
        ),
        Expanded(
          child: _QuickActionButton(
            icon: Icons.receipt_long_rounded,
            label: 'Pagar',
          ),
        ),
        Expanded(
          child: _QuickActionButton(
            icon: Icons.south_west_rounded,
            label: 'Depositar',
          ),
        ),
        Expanded(
          child: _QuickActionButton(
            icon: Icons.grid_view_rounded,
            label: 'Mais',
          ),
        ),
      ],
    );
  }
}

class _QuickActionButton extends StatefulWidget {
  const _QuickActionButton({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  State<_QuickActionButton> createState() => _QuickActionButtonState();
}

class _QuickActionButtonState extends State<_QuickActionButton> {
  bool _pressed = false;

  void _changePressedState(bool pressed) {
    if (_pressed == pressed) {
      return;
    }

    setState(() {
      _pressed = pressed;
    });
  }

  void _showMessage() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${widget.label} estará disponível em breve.'),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          backgroundColor: AppColors.ink,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.label,
      child: GestureDetector(
        onTap: _showMessage,
        onTapDown: (_) => _changePressedState(true),
        onTapUp: (_) => _changePressedState(false),
        onTapCancel: () => _changePressedState(false),
        child: AnimatedScale(
          scale: _pressed ? 0.92 : 1,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          child: Column(
            children: [
              AnimatedContainer(
                width: 52,
                height: 52,
                duration: const Duration(milliseconds: 160),
                decoration: BoxDecoration(
                  color: _pressed
                      ? AppColors.accent.withValues(alpha: 0.18)
                      : AppColors.surfaceSoft,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: Icon(widget.icon, color: AppColors.accent, size: 24),
              ),
              const SizedBox(height: 9),
              Text(
                widget.label,
                style: const TextStyle(
                  color: AppColors.ink,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
