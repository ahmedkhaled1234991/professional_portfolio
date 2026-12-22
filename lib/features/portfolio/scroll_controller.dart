import 'package:flutter/material.dart';

import '../../core/responsive/breakpoints.dart';

/// Coordinates smooth section scrolling and scroll-spy active tab tracking.
class PortfolioScrollController {
  PortfolioScrollController({required int sectionCount})
      : sectionKeys = List.generate(sectionCount, (_) => GlobalKey()),
        topKey = GlobalKey() {
    scrollController.addListener(_handleScroll);
  }

  final ScrollController scrollController = ScrollController();
  final GlobalKey topKey;
  final List<GlobalKey> sectionKeys;
  final ValueNotifier<int> activeTab = ValueNotifier<int>(0);
  final ValueNotifier<bool> isScrolled = ValueNotifier<bool>(false);

  bool _isAnimatingToTab = false;
  int _animationGeneration = 0;

  void _handleScroll() {
    if (!scrollController.hasClients) return;

    final position = scrollController.position;
    final scrolledNow = position.pixels > 12;
    if (isScrolled.value != scrolledNow) {
      isScrolled.value = scrolledNow;
    }

    if (_isAnimatingToTab) return;

    // Select the last tab when the page reaches the bottom.
    if (position.maxScrollExtent > 0 &&
        position.pixels >= position.maxScrollExtent - 24) {
      _setActiveTab(sectionKeys.length - 1);
      return;
    }

    const headerThreshold = Breakpoints.headerHeight + 48;
    int current = 0;
    for (int i = 0; i < sectionKeys.length; i++) {
      final ctx = sectionKeys[i].currentContext;
      if (ctx == null) continue;
      final renderObject = ctx.findRenderObject();
      if (renderObject is! RenderBox || !renderObject.hasSize) continue;
      final dy = renderObject.localToGlobal(Offset.zero).dy;
      if (dy <= headerThreshold) {
        current = i;
      } else {
        break;
      }
    }
    _setActiveTab(current);
  }

  void _setActiveTab(int index) {
    if (index >= 0 && index < sectionKeys.length && activeTab.value != index) {
      activeTab.value = index;
    }
  }

  /// Smoothly scrolls to a section key, pausing scroll-spy during the transition.
  Future<void> scrollToSection(int index) async {
    if (index < 0 || index >= sectionKeys.length) return;
    final key = sectionKeys[index];
    final target = key.currentContext;
    if (target == null) return;

    final gen = ++_animationGeneration;
    _isAnimatingToTab = true;
    _setActiveTab(index);

    final disableAnimations = MediaQuery.disableAnimationsOf(target);
    final duration = disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 600);
    const curve = Cubic(0.22, 1, 0.36, 1);

    try {
      if (scrollController.hasClients) {
        final box = target.findRenderObject();
        if (box is RenderBox && box.hasSize) {
          final targetY = box.localToGlobal(Offset.zero).dy;
          final desiredOffset = (scrollController.offset +
                  targetY -
                  Breakpoints.headerHeight -
                  12)
              .clamp(0.0, scrollController.position.maxScrollExtent);

          if (duration == Duration.zero) {
            scrollController.jumpTo(desiredOffset);
          } else {
            await scrollController.animateTo(
              desiredOffset,
              duration: duration,
              curve: curve,
            );
          }
        } else {
          await Scrollable.ensureVisible(
            target,
            duration: duration,
            curve: curve,
          );
        }
      }
    } finally {
      if (gen == _animationGeneration) {
        _isAnimatingToTab = false;
      }
    }
  }

  /// Smoothly scrolls back to the top hero section.
  Future<void> scrollToTop() async {
    if (!scrollController.hasClients) return;
    final gen = ++_animationGeneration;
    _isAnimatingToTab = true;
    _setActiveTab(0);

    final ctx = topKey.currentContext;
    final disableAnimations =
        ctx != null ? MediaQuery.disableAnimationsOf(ctx) : false;

    try {
      if (disableAnimations) {
        scrollController.jumpTo(0);
      } else {
        await scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 600),
          curve: const Cubic(0.22, 1, 0.36, 1),
        );
      }
    } finally {
      if (gen == _animationGeneration) {
        _isAnimatingToTab = false;
      }
    }
  }

  void dispose() {
    scrollController.removeListener(_handleScroll);
    scrollController.dispose();
    activeTab.dispose();
    isScrolled.dispose();
  }
}
