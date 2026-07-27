import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class PaginatedListView<T> extends StatefulWidget {
  final PagingController<int, T> pagingController;
  final Future<List<T>> Function(int offset) fetchData;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Widget Function(BuildContext context, T item, int index)
  noMoreItemBuilder;

  PaginatedListView({
    required this.pagingController,
    required this.fetchData,
    required this.itemBuilder,
    required this.noMoreItemBuilder,
  });

  @override
  _PaginatedListViewState<T> createState() => _PaginatedListViewState<T>();
}

class _PaginatedListViewState<T> extends State<PaginatedListView<T>> {
  int _pageSize = 0;

  @override
  void initState() {
    widget.pagingController.addPageRequestListener((pageKey) {
      _fetchPage(pageKey);
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _fetchPage(int pageKey) async {
    try {
      final newItems = await widget.fetchData(pageKey * 25);

      final isLastPage = newItems.length < 25;
      if (isLastPage) {
        widget.pagingController.appendLastPage(newItems);
      } else {
        _pageSize += 25;
        widget.pagingController.appendPage(newItems, pageKey + 1);
      }
    } catch (error) {
      widget.pagingController.error = error;
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.transparent,
    body: RefreshIndicator(
      onRefresh: () => Future.sync(() {
        _pageSize = 0;
        widget.pagingController.refresh();
      }),
      displacement: 50,
      color: Colors.blue,

      child: PagedListView<int, T>(
        physics: const BouncingScrollPhysics(),
        pagingController: widget.pagingController,

        builderDelegate: PagedChildBuilderDelegate<T>(
          itemBuilder: (context, item, index) {
            if (index == widget.pagingController.itemList!.length - 1) {
              return widget.noMoreItemBuilder(context, item, index);
            }
            return widget.itemBuilder(context, item, index);
          },
        ),
      ),
    ),
  );
}