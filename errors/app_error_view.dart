import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppErrorView extends StatelessWidget {
  const AppErrorView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.primaryActionLabel,
    this.onPrimaryAction,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.userDetails,
    this.errorCode,
  });

  final IconData icon;
  final String title;
  final String message;

  final String? primaryActionLabel;
  final VoidCallback? onPrimaryAction;

  final String? secondaryActionLabel;
  final VoidCallback? onSecondaryAction;

  final String? userDetails;

  final String? errorCode;

  bool get _shouldShowDetails =>
      kDebugMode && (userDetails != null || errorCode != null);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _ErrorIcon(icon: icon),

                  const SizedBox(height: 24),

                  Text(
                    title,
                    style: theme.textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  Text(
                    message,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  if (_shouldShowDetails) ...[
                    const SizedBox(height: 16),
                    _InlineDetails(
                      userDetails: userDetails,
                      errorCode: errorCode,
                    ),
                  ],

                  if (primaryActionLabel != null) ...[
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: onPrimaryAction,
                        child: Text(primaryActionLabel!),
                      ),
                    ),
                  ],

                  if (secondaryActionLabel != null) ...[
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: onSecondaryAction,
                        child: Text(secondaryActionLabel!),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ErrorIcon extends StatelessWidget {
  const _ErrorIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.errorContainer,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: 40,
        color: colors.onErrorContainer,
      ),
    );
  }
}


class _InlineDetails extends StatefulWidget {
  const _InlineDetails({
    this.userDetails,
    this.errorCode,
  });

  final String? userDetails;
  final String? errorCode;

  @override
  State<_InlineDetails> createState() => _InlineDetailsState();
}

class _InlineDetailsState extends State<_InlineDetails> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      children: [
        TextButton.icon(
          onPressed: () => setState(() => _expanded = !_expanded),
          icon: Icon(
            _expanded ? Icons.expand_less : Icons.expand_more,
          ),
          label: Text(_expanded ? 'Hide details' : 'Show details'),
        ),

        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: !_expanded
              ? const SizedBox.shrink()
              : Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.userDetails != null)
                  Text(
                    widget.userDetails!,
                    style: theme.textTheme.bodyMedium,
                  ),

                if (widget.errorCode != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    'Error code: ${widget.errorCode}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
