import 'package:flutter/material.dart';
import 'package:fieldlog_mobile/app_typography.dart';
import '../theme/app_colors.dart';

class DiscardGuard extends StatefulWidget {
  final bool Function() needsConfirm;
  final Future<void> Function() onDiscard;
  final bool Function()? isBusy;
  final Future<void> Function()? onSaveDraft;
  final bool Function()? canSaveDraft;
  final Widget child;

  const DiscardGuard({
    super.key,
    required this.needsConfirm,
    required this.onDiscard,
    this.isBusy,
    this.onSaveDraft,
    this.canSaveDraft,
    required this.child,
  });

  @override
  State<DiscardGuard> createState() => _DiscardGuardState();
}

class _DiscardGuardState extends State<DiscardGuard> {
  bool _asking = false;

  Future<void> _handlePop(bool didPop, Object? result) async {
    if (didPop || _asking || (widget.isBusy?.call() ?? false)) return;
    final navigator = Navigator.of(context);
    if (!widget.needsConfirm()) {
      navigator.pop(result);
      return;
    }
    _asking = true;
    try {
      final choice = await showDiscardSheet(
        context,
        canSaveDraft:
            widget.onSaveDraft != null && (widget.canSaveDraft?.call() ?? true),
      );
      if (choice == DiscardChoice.keepEditing || !mounted) return;
      if (choice == DiscardChoice.saveDraft) {
        await widget.onSaveDraft!();
      } else {
        await widget.onDiscard();
      }
      if (mounted) navigator.pop(result);
    } finally {
      _asking = false;
    }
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

enum DiscardChoice { keepEditing, saveDraft, discard }

Future<DiscardChoice> showDiscardSheet(
  BuildContext context, {
  bool canSaveDraft = false,
}) async {
  final choice = await showModalBottomSheet<DiscardChoice>(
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
            Text(
              canSaveDraft
                  ? 'Leave this observation?'
                  : 'Discard this observation?',
              textAlign: TextAlign.center,
              style: AppTypography.textStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              canSaveDraft
                  ? 'Save it as a draft to finish later. Discard deletes all data and attached media.'
                  : 'All data and attached media will be deleted.',
              textAlign: TextAlign.center,
              style: AppTypography.textStyle(
                fontSize: 15,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, DiscardChoice.keepEditing),
              child: const Text('Keep editing'),
            ),
            if (canSaveDraft) ...[
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => Navigator.pop(ctx, DiscardChoice.saveDraft),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.accent,
                  side: const BorderSide(color: AppColors.accent),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: const Text('Save as draft'),
              ),
            ],
            const SizedBox(height: 4),
            TextButton(
              onPressed: () => Navigator.pop(ctx, DiscardChoice.discard),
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
  return choice ?? DiscardChoice.keepEditing;
}
