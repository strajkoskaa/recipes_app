import 'package:flutter/material.dart';
import '../theme.dart';

class Glass extends StatelessWidget {
  final Widget child;
  final double radius;
  const Glass({super.key, required this.child, this.radius = 28});

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(radius),
    child: ColoredBox(
      color: Colors.white.withValues(alpha: .55),
      child: child,
    ),
  );
}

class MenuPage extends StatelessWidget {
  final String title;
  final Widget child;
  final List<Widget> actions;
  const MenuPage(
      {super.key,
        required this.title,
        required this.child,
        this.actions = const []});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      backgroundColor: oat,
      scrolledUnderElevation: 0,
      toolbarHeight: 72,
      titleSpacing: 16,
      title: Text(title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: heading(23)),
      actions: actions,
    ),
    body: SafeArea(child: child),
  );
}

class SearchField extends StatelessWidget {
  final String hint;
  final ValueChanged<String> onChanged;
  const SearchField({super.key, required this.hint, required this.onChanged});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
    child: TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: const Icon(Icons.search, color: orange),
        filled: true,
        fillColor: Colors.white.withValues(alpha: .55),
        border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(40)),
      ),
    ),
  );
}

class AsyncView<T> extends StatelessWidget {
  final Future<T> future;
  final VoidCallback onRetry;
  final Widget Function(T data) builder;
  const AsyncView(
      {super.key,
        required this.future,
        required this.onRetry,
        required this.builder});

  @override
  Widget build(BuildContext context) => FutureBuilder<T>(
    future: future,
    builder: (context, s) {
      if (s.connectionState != ConnectionState.done) {
        return const Center(child: CircularProgressIndicator());
      }
      if (s.hasError) {
        return Center(
            child: TextButton(
                onPressed: onRetry, child: const Text('Try again')));
      }
      return builder(s.data as T);
    },
  );
}