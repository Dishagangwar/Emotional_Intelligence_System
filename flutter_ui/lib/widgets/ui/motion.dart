import 'package:flutter/material.dart';

import '../../theme/emo_tokens.dart';

/// True when the OS asks for reduced motion; entrance animations then snap to
/// their end state.
bool emoReduceMotion(BuildContext context) =>
    MediaQuery.maybeDisableAnimationsOf(context) ?? false;

/// [duration], or [Duration.zero] when the OS asks for reduced motion.
Duration emoDuration(BuildContext context, Duration duration) =>
    emoReduceMotion(context) ? Duration.zero : duration;

/// Fades and slides its child up into place the first time it is built.
///
/// Give siblings increasing [order] values to stagger them. The delay is part
/// of the controller's timeline (an [Interval]) rather than a timer, so it
/// settles cleanly in tests and never leaks when the widget is disposed.
class Reveal extends StatefulWidget {
  final Widget child;

  /// Position in a stagger sequence. Delay is `order * step`, capped.
  final int order;
  final Duration step;
  final Duration duration;
  final double offset;

  const Reveal({
    super.key,
    required this.child,
    this.order = 0,
    this.step = const Duration(milliseconds: 60),
    this.duration = EmoMotion.slow,
    this.offset = 16,
  });

  /// Longest wait before an item starts, so long lists don't feel slow.
  static const Duration maxDelay = Duration(milliseconds: 360);

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final Duration _delay = Duration(
    milliseconds: (widget.step.inMilliseconds * widget.order).clamp(
      0,
      Reveal.maxDelay.inMilliseconds,
    ),
  );
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: _delay + widget.duration,
  );
  late final Animation<double> _t = CurvedAnimation(
    parent: _c,
    curve: Interval(
      _delay.inMilliseconds / _c.duration!.inMilliseconds,
      1,
      curve: EmoMotion.emphasized,
    ),
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (emoReduceMotion(context)) {
      _c.value = 1;
    } else {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _t,
      child: widget.child,
      builder: (context, child) => Opacity(
        opacity: _t.value.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, (1 - _t.value) * widget.offset),
          child: child,
        ),
      ),
    );
  }
}

/// Plays a short fade + rise every time [index] changes, for tab content that
/// stays mounted. Only the active child animates.
class TabTransition extends StatefulWidget {
  final int index;
  final Widget child;

  const TabTransition({super.key, required this.index, required this.child});

  @override
  State<TabTransition> createState() => _TabTransitionState();
}

class _TabTransitionState extends State<TabTransition>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: EmoMotion.medium,
    value: 1,
  );
  late final Animation<double> _t = CurvedAnimation(
    parent: _c,
    curve: EmoMotion.standard,
  );

  @override
  void didUpdateWidget(TabTransition old) {
    super.didUpdateWidget(old);
    if (old.index != widget.index && !emoReduceMotion(context)) {
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _t,
      child: AnimatedBuilder(
        animation: _t,
        child: widget.child,
        builder: (context, child) => Transform.translate(
          offset: Offset(0, (1 - _t.value) * 10),
          child: child,
        ),
      ),
    );
  }
}

/// Route transition for bottom sheets and dialogs that matches the app's
/// easing, or none at all when the OS asks for reduced motion.
AnimationStyle emoModalStyle(BuildContext context) => emoReduceMotion(context)
    ? AnimationStyle.noAnimation
    : const AnimationStyle(
        duration: EmoMotion.medium,
        reverseDuration: EmoMotion.fast,
        curve: EmoMotion.emphasized,
        reverseCurve: Curves.easeInCubic,
      );
