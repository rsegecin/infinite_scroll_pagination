import 'package:flutter/widgets.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:infinite_scroll_pagination/src/base/common.dart';
import 'package:infinite_scroll_pagination/src/core/animated_paging_state.dart';

class AnimatedPagingListener<PageKeyType, ItemType> extends StatelessWidget {
  const AnimatedPagingListener({
    super.key,
    required this.controller,
    required this.builder,
  });

  final AnimatedPagingController<PageKeyType, ItemType> controller;
  final Widget Function(
    BuildContext context,
    AnimatedPagingState<PageKeyType, ItemType> state,
    NextPageCallback fetchNextPage,
  ) builder;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AnimatedPagingState<PageKeyType, ItemType>>(
      valueListenable: controller,
      builder: (context, state, _) => builder(
        context,
        state,
        controller.fetchNextPage,
      ),
    );
  }
}
