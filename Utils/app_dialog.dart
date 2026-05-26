import 'dart:ui';
import 'package:flutter/material.dart';

enum DialogType {
  success,
  error,
  warning,
  info,
}

class AppDialog {
  static Future<bool?> show({
    required BuildContext context,
    required String title,
    required String message,

    DialogType type = DialogType.info,

    String confirmText = "Continue",
    String cancelText = "Cancel",

    VoidCallback? onConfirm,
    VoidCallback? onCancel,

    bool showCancelButton = true,
    bool barrierDismissible = true,
  }) {
    final style = _dialogData(type);
    final colors = Theme.of(context).colorScheme;

    return showGeneralDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierLabel: '',

      barrierColor: Colors.black54,

      transitionDuration: const Duration(
        milliseconds: 350,
      ),

      pageBuilder: (_, __, ___) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
            ),

            child: TweenAnimationBuilder(
              duration: const Duration(
                milliseconds: 400,
              ),

              tween: Tween(
                begin: .95,
                end: 1.0,
              ),

              builder: (_, scale, child) {
                return Transform.scale(
                  scale: scale,
                  child: child,
                );
              },

              child: ClipRRect(
                borderRadius:
                BorderRadius.circular(32),

                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: 15,
                    sigmaY: 15,
                  ),

                  child: Container(
                    width: double.infinity,

                    padding:
                    const EdgeInsets.all(
                      24,
                    ),

                    decoration: BoxDecoration(
                      color: colors
                          .surfaceContainerHigh
                          .withOpacity(.95),

                      borderRadius:
                      BorderRadius.circular(
                        32,
                      ),

                      border: Border.all(
                        color: colors.outlineVariant
                            .withOpacity(.4),
                      ),

                      boxShadow: [
                        BoxShadow(
                          blurRadius: 30,
                          spreadRadius: -5,
                          offset: const Offset(
                            0,
                            15,
                          ),
                          color: Colors.black
                              .withOpacity(.15),
                        )
                      ],
                    ),

                    child: Material(
                      color: Colors.transparent,

                      child: Column(
                        mainAxisSize:
                        MainAxisSize.min,

                        children: [

                          AnimatedContainer(
                            duration:
                            const Duration(
                              milliseconds:
                              300,
                            ),

                            height: 85,
                            width: 85,

                            decoration:
                            BoxDecoration(
                              shape:
                              BoxShape.circle,

                              color: style
                                  .color
                                  .withOpacity(
                                .15,
                              ),
                            ),

                            child: Icon(
                              style.icon,
                              size: 40,
                              color:
                              style.color,
                            ),
                          ),

                          const SizedBox(
                            height: 22,
                          ),

                          Text(
                            title,
                            textAlign:
                            TextAlign.center,

                            style:
                            Theme.of(
                              context,
                            )
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),

                          const SizedBox(
                            height: 12,
                          ),

                          Text(
                            message,
                            textAlign:
                            TextAlign.center,

                            style:
                            Theme.of(
                              context,
                            )
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                              color:
                              colors
                                  .onSurfaceVariant,
                              height:
                              1.4,
                            ),
                          ),

                          const SizedBox(
                            height: 28,
                          ),

                          Row(
                            children: [
                              if (showCancelButton)
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () {
                                      onCancel?.call();
                                      Navigator.pop(context, false);
                                    },
                                    style: OutlinedButton.styleFrom(
                                      minimumSize: const Size(double.infinity, 52),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      side: BorderSide(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .outlineVariant,
                                      ),
                                      foregroundColor:
                                      Theme.of(context).colorScheme.onSurface,
                                    ),
                                    child: Text(cancelText),
                                  ),
                                ),

                              if (showCancelButton)
                                const SizedBox(width: 12),

                              Expanded(
                                child: FilledButton(
                                  onPressed: () {
                                    onConfirm?.call();
                                    Navigator.pop(context, true);
                                  },
                                  style: FilledButton.styleFrom(
                                    minimumSize: const Size(double.infinity, 52),
                                    backgroundColor:
                                    Theme.of(context).colorScheme.primary,
                                    foregroundColor:
                                    Theme.of(context).colorScheme.onPrimary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    elevation: 0,
                                  ),
                                  child: Text(
                                    confirmText,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },

      transitionBuilder:
          (_, animation, __, child) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween(
              begin: const Offset(
                0,
                .1,
              ),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve:
                Curves.easeOutCubic,
              ),
            ),

            child: child,
          ),
        );
      },
    );
  }

  static _DialogData _dialogData(
      DialogType type,
      ) {
    switch (type) {
      case DialogType.success:
        return const _DialogData(
          Icons.check_circle_rounded,
          Color(0xff22C55E),
        );

      case DialogType.error:
        return const _DialogData(
          Icons.cancel_rounded,
          Color(0xffEF4444),
        );

      case DialogType.warning:
        return const _DialogData(
          Icons.warning_rounded,
          Color(0xffF59E0B),
        );

      case DialogType.info:
        return const _DialogData(
          Icons.info_rounded,
          Color(0xff7C4DFF),
        );
    }
  }
}

class _DialogData {
  final IconData icon;
  final Color color;

  const _DialogData(
      this.icon,
      this.color,
      );
}