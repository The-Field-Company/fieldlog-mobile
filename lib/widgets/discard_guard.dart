import 'package:flutter/material.dart';
import 'package:fieldlog_mobile/app_typography.dart';
import '../theme/app_colors.dart';

class DiscardGuard extends StatefulWidget {
  final bool Function() needsConfirm;
  final Future<void> Function() onDiscard;
  final Widget child;

  const DiscardGuard({
    super.key,
    required this.needsConfirm,
    required this.onDiscard,
    required this.child,
  });

  @override
  State<DiscardGuard> createState() => _DiscardGuardState();
}

class _DiscardGuardState extends State<DiscardGuard> {
  bool _asking = false;

  Future<void> _handlePop(bool didPop, Object? result) async {
    if (didPop || _asking) return;
    final navigator = Navigator.of(context);
    if (!widget.needsConfirm()) {
      navigator.pop(result);
      return;
    }
    _asking = true;
    final discard = await showDiscardSheet(context);
    _asking = false;
    if (!discard || !mounted) return;
    await widget.onDiscard();
    if (mounted) navigator.pop(result);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: _handlePop,
      child: widget.child,
    );
  }
}

Future<bool> showDiscardSheet(BuildContext context) async {
  final discard = await showModalBottomSheet<bool>(
    context: context,
    backgroundColor: AppColors.primaryBg,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(32, 24, 32, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              Icons.delete_outline,
              size: 32,
              color: Colors.orange.shade700,
            ),
            const SizedBox(height: 16),
            Text(
              'Discard this observation?',
              textAlign: TextAlign.center,
              style: AppTypography.textStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'What you entered and any photos, videos or recordings '
              'on this form will be deleted.',
              textAlign: TextAlign.center,
              style: AppTypography.textStyle(
                fontSize: 15,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Keep editing'),
            ),
            const SizedBox(height: 4),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.error,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(
                'Discard',
                style: AppTypography.textStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.error,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
  return discard ?? false;
}
