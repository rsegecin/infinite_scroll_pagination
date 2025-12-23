
import 'dart:async';
import 'dart:ui';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:infinite_scroll_pagination/src/core/animated_paging_state.dart';

/// The Flutter layout protocols supported by [PagedLayoutBuilder].
enum PagedLayoutProtocol { sliver, box }

/// All possible status for a pagination.
enum PagingStatus {
  noItemsFound,
  loadingFirstPage,
  firstPageError,
  ongoing,
  subsequentPageError,
  completed,
}

/// Called to request a new page of data.
typedef NextPageCallback = VoidCallback;

/// A callback to get the next page key.
/// If this function returns `null`, it indicates that there are no more pages to load.
typedef NextPageKeyCallback<PageKeyType, ItemType> = PageKeyType? Function(
    PagingState<PageKeyType, ItemType> state);

/// A callback to get the next page key.
/// If this function returns `null`, it indicates that there are no more pages to load.
typedef AnimatedNextPageKeyCallback<PageKeyType, ItemType> = PageKeyType? Function(
    AnimatedPagingState<PageKeyType, ItemType> state);

/// A callback to fetch a page.
typedef FetchPageCallback<PageKeyType, ItemType> = FutureOr<List<ItemType>>
    Function(PageKeyType pageKey);