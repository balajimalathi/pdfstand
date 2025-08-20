import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef ProviderBuilder<TState, TNotifier> = Widget Function(
    BuildContext context,
    TState state,
    TNotifier notifier,
    WidgetRef ref,
    );

typedef OnLoad<TNotifier> = void Function(TNotifier notifier, WidgetRef ref);

class BaseView<TNotifier extends Notifier<TState>, TState>
    extends ConsumerStatefulWidget {
  final NotifierProvider<TNotifier, TState> provider;
  final OnLoad<TNotifier>? onLoad;
  final ProviderBuilder<TState, TNotifier> builder;

  const BaseView({
    super.key,
    required this.provider,
    this.onLoad,
    required this.builder,
  });

  @override
  ConsumerState<BaseView<TNotifier, TState>> createState() =>
      _BaseViewState<TNotifier, TState>();
}

class _BaseViewState<TNotifier extends Notifier<TState>, TState>
    extends ConsumerState<BaseView<TNotifier, TState>> {
  bool _didCallOnLoad = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // trigger only once
    if (!_didCallOnLoad && widget.onLoad != null) {
      final notifier = ref.read(widget.provider.notifier);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onLoad?.call(notifier, ref);
      });
      _didCallOnLoad = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(widget.provider);
    final notifier = ref.read(widget.provider.notifier);
    return widget.builder(context, state, notifier, ref);
  }
}
