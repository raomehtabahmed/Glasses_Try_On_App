import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/widgets/shimmer_loader.dart';
import 'package:eyewear_shop/core/widgets/error_boundary.dart';

enum AsyncHandlerStatus { loading, error, data, none }

class AsyncHandler<T> extends StatelessWidget {
  const AsyncHandler({
    super.key,
    required this.asyncValue,
    required this.data,
    this.loading,
    this.error,
    this.skipLoading = false,
    this.skipError = false,
    this.skipData = false,
  });

  final AsyncValue<T> asyncValue;
  final Widget Function(T data) data;
  final Widget Function()? loading;
  final Widget Function(Object error, StackTrace? stack)? error;
  final bool skipLoading;
  final bool skipError;
  final bool skipData;

  @override
  Widget build(BuildContext context) {
    return asyncValue.when(
      loading: () {
        if (skipLoading) return const SizedBox.shrink();
        return loading?.call() ?? const _DefaultLoadingWidget();
      },
      error: (e, stack) {
        if (skipError) return const SizedBox.shrink();
        return error?.call(e, stack) ?? _DefaultErrorWidget(
          error: e,
          onRetry: null,
        );
      },
      data: (value) {
        if (skipData) return const SizedBox.shrink();
        return data(value);
      },
    );
  }
}

class AsyncHandlerWidget<T> extends ConsumerWidget {
  const AsyncHandlerWidget({
    super.key,
    required this.provider,
    required this.data,
    this.loading,
    this.error,
    this.onRetry,
  });

  final ProviderBase<AsyncValue<T>> provider;
  final Widget Function(T data) data;
  final Widget Function()? loading;
  final Widget Function(Object error, StackTrace? stack, VoidCallback? retry)? error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncValue = ref.watch(provider as ProviderListenable<AsyncValue<T>>);

    return AsyncHandler<T>(
      asyncValue: asyncValue,
      data: data,
      loading: loading,
      error: error != null
          ? (e, stack) => error!(e, stack, onRetry)
          : null,
    );
  }
}

class _DefaultLoadingWidget extends StatelessWidget {
  const _DefaultLoadingWidget();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 40,
              height: 40,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Loading...',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DefaultErrorWidget extends StatelessWidget {
  const _DefaultErrorWidget({
    required this.error,
    this.onRetry,
  });

  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 48,
              color: Colors.red.shade300,
            ),
            const SizedBox(height: 16),
            const Text(
              'Something went wrong',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error.toString(),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade500,
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 20),
              TextButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh, size: 18),
                label: const Text('Retry'),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class AsyncHandlerList<T> extends StatelessWidget {
  const AsyncHandlerList({
    super.key,
    required this.asyncValue,
    required this.itemBuilder,
    required this.itemCount,
    this.loading,
    this.error,
    this.onRetry,
    this.emptyWidget,
    this.separator,
    this.physics,
    this.padding,
    this.shrinkWrap = false,
  });

  final AsyncValue<List<T>> asyncValue;
  final Widget Function(BuildContext context, int index, T item) itemBuilder;
  final int Function(List<T> items)? itemCount;
  final Widget Function()? loading;
  final Widget Function(Object error, StackTrace? stack, VoidCallback? retry)? error;
  final VoidCallback? onRetry;
  final Widget? emptyWidget;
  final Widget Function(int index)? separator;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry? padding;
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) {
    return AsyncHandler<List<T>>(
      asyncValue: asyncValue,
      data: (items) {
        final count = itemCount?.call(items) ?? items.length;
        if (count == 0) {
          return emptyWidget ?? const SizedBox.shrink();
        }
        if (separator != null) {
          return ListView.separated(
            physics: physics,
            padding: padding,
            shrinkWrap: shrinkWrap,
            itemCount: count,
            separatorBuilder: (context, index) => separator!(index),
            itemBuilder: (context, index) => itemBuilder(context, index, items[index]),
          );
        }
        return ListView.builder(
          physics: physics,
          padding: padding,
          shrinkWrap: shrinkWrap,
          itemCount: count,
          itemBuilder: (context, index) => itemBuilder(context, index, items[index]),
        );
      },
      loading: loading,
      error: error != null
          ? (e, stack) => error!(e, stack, onRetry)
          : null,
    );
  }
}

class AsyncHandlerGrid<T> extends StatelessWidget {
  const AsyncHandlerGrid({
    super.key,
    required this.asyncValue,
    required this.itemBuilder,
    required this.gridDelegate,
    this.itemCount,
    this.loading,
    this.error,
    this.onRetry,
    this.emptyWidget,
    this.physics,
    this.padding,
    this.shrinkWrap = false,
  });

  final AsyncValue<List<T>> asyncValue;
  final Widget Function(BuildContext context, int index, T item) itemBuilder;
  final SliverGridDelegate gridDelegate;
  final int Function(List<T> items)? itemCount;
  final Widget Function()? loading;
  final Widget Function(Object error, StackTrace? stack, VoidCallback? retry)? error;
  final VoidCallback? onRetry;
  final Widget? emptyWidget;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry? padding;
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) {
    return AsyncHandler<List<T>>(
      asyncValue: asyncValue,
      data: (items) {
        final count = itemCount?.call(items) ?? items.length;
        if (count == 0) {
          return emptyWidget ?? const SizedBox.shrink();
        }
        return GridView.builder(
          physics: physics,
          padding: padding,
          shrinkWrap: shrinkWrap,
          gridDelegate: gridDelegate,
          itemCount: count,
          itemBuilder: (context, index) => itemBuilder(context, index, items[index]),
        );
      },
      loading: loading,
      error: error != null
          ? (e, stack) => error!(e, stack, onRetry)
          : null,
    );
  }
}