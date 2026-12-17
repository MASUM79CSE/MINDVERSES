import 'dart:ui';
import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../guidance/game_guidance_config.dart';
import 'app_button.dart';
import 'glass_container.dart';

/// Interactive iOS 27 glassmorphic guidance overlay modal for first-time mini-game tutorial steps.
class GameGuidanceOverlay extends StatefulWidget {
  final GameGuidanceConfig config;
  final VoidCallback onCompleted;
  final VoidCallback onSkipped;

  const GameGuidanceOverlay({
    super.key,
    required this.config,
    required this.onCompleted,
    required this.onSkipped,
  });

  @override
  State<GameGuidanceOverlay> createState() => _GameGuidanceOverlayState();
}

class _GameGuidanceOverlayState extends State<GameGuidanceOverlay> {
  int _currentStepIndex = 0;

  void _nextStep() {
    if (_currentStepIndex < widget.config.totalSteps - 1) {
      setState(() => _currentStepIndex++);
    } else {
      widget.onCompleted();
    }
  }

  void _previousStep() {
    if (_currentStepIndex > 0) {
      setState(() => _currentStepIndex--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final step = widget.config.steps[_currentStepIndex];
    final isFirstStep = _currentStepIndex == 0;
    final isLastStep = _currentStepIndex == widget.config.totalSteps - 1;
    final accentColor = step.accentColor ?? AppColors.primary;

    return Stack(
      children: [
        // Dimmed Backdrop Filter
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: Container(
              color: Colors.black.withValues(alpha: 0.65),
            ),
          ),
        ),

        // Centered Glassmorphic Guidance Modal
        Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: GlassContainer(
                borderRadius: 28,
                blur: 24,
                padding: const EdgeInsets.all(28),
                color: AppColors.surfaceCard.withValues(alpha: 0.85),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Top Category & Step Progress Bar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: accentColor.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            widget.config.category.toUpperCase(),
                            style: AppTypography.labelSmall.copyWith(color: accentColor),
                          ),
                        ),
                        Text(
                          'Step ${_currentStepIndex + 1} of ${widget.config.totalSteps}',
                          style: AppTypography.labelSmall.copyWith(color: AppColors.textMuted),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Step Icon Display
                    Center(
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: accentColor.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                          border: Border.all(color: accentColor.withValues(alpha: 0.4), width: 1.5),
                          boxShadow: [
                            BoxShadow(
                              color: accentColor.withValues(alpha: 0.25),
                              blurRadius: 18,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(step.icon, size: 36, color: accentColor),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Step Title & Game Name
                    Text(
                      step.title,
                      style: AppTypography.displayMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.config.gameName,
                      style: AppTypography.titleMedium.copyWith(color: AppColors.textSecondary),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),

                    // Step Detailed Description
                    Text(
                      step.description,
                      style: AppTypography.bodyLarge,
                      textAlign: TextAlign.center,
                    ),

                    // Beginner Tip Box (if available)
                    if (step.tipText != null) ...[
                      const SizedBox(height: 18),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.starGold.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.starGold.withValues(alpha: 0.3), width: 1),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.lightbulb_outline_rounded, color: AppColors.starGold, size: 20),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                step.tipText!,
                                style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 28),

                    // Navigation Controls (Skip, Previous, Next / Start Playing)
                    Row(
                      children: [
                        if (!isFirstStep) ...[
                          IconButton(
                            onPressed: _previousStep,
                            icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
                            color: AppColors.textSecondary,
                            tooltip: 'Previous Step',
                          ),
                          const SizedBox(width: 8),
                        ],
                        TextButton(
                          onPressed: widget.onSkipped,
                          child: Text(
                            'Skip',
                            style: AppTypography.labelLarge.copyWith(color: AppColors.textMuted),
                          ),
                        ),
                        const Spacer(),
                        AppButton(
                          label: isLastStep ? 'Start Playing' : 'Next',
                          icon: isLastStep ? Icons.play_arrow_rounded : Icons.arrow_forward_rounded,
                          variant: AppButtonVariant.primary,
                          height: 46,
                          onPressed: _nextStep,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
