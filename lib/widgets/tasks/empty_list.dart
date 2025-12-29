import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class EmptyList extends StatelessWidget {
  const EmptyList({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        spacing: 20,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            CupertinoIcons.exclamationmark_bubble,
            size: 160,
            color: Theme.of(context).colorScheme.secondary.withAlpha(140),
          ),
          Text(
            'No Tasks Yet',
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: Theme.of(context).colorScheme.secondary.withAlpha(150),
            ),
          ),
        ],
      ),
    );
  }
}
