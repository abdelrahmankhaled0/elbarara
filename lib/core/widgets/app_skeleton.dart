import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

// شكل التحميل الموحّد في الأبلكيشن (بدل الـ Shimmer):
// - Pulse: لون الهيكل بيتنفّس بين لونين من ألوان الثيم
// - نبضة خفيفة: الكارت بيكبر ويصغر بنعومة (bounce) طول ما هو بيحمّل
// - لما الداتا توصل، المحتوى بيظهر بـ fade
class AppSkeleton extends StatefulWidget {
  const AppSkeleton({
    super.key,
    required this.enabled,
    required this.child,
    this.onGreen = false,
  });

  final bool enabled;
  final Widget child;
  // true لو الـ skeleton جوّه كارت أخضر (زي كارت التاريخ في الهوم)
  final bool onGreen;

  @override
  State<AppSkeleton> createState() => _AppSkeletonState();
}

class _AppSkeletonState extends State<AppSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  late final Animation<double> _scale = Tween<double>(
    begin: 0.985,
    end: 1.0,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine));

  @override
  void initState() {
    super.initState();
    if (widget.enabled) _controller.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(covariant AppSkeleton oldWidget) {
    super.didUpdateWidget(oldWidget);
    // الأنيميشن شغال بس وقت التحميل عشان ميستهلكش بطارية على الفاضي
    if (widget.enabled && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!widget.enabled && _controller.isAnimating) {
      _controller.animateTo(1.0, duration: const Duration(milliseconds: 200));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final effect = widget.onGreen
        ? PulseEffect(
            from: colors.onCard.withValues(alpha: 0.12),
            to: colors.onCard.withValues(alpha: 0.30),
            duration: const Duration(milliseconds: 900),
          )
        : PulseEffect(
            from: colors.border,
            to: colors.tint.withValues(alpha: 0.4),
            duration: const Duration(milliseconds: 900),
          );

    return ScaleTransition(
      scale: _scale,
      child: Skeletonizer(
        enabled: widget.enabled,
        effect: effect,
        enableSwitchAnimation: true,
        child: widget.child,
      ),
    );
  }
}
