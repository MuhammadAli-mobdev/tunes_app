import 'package:flutter/material.dart';
import 'package:tunes_app/models/tune_item_model.dart';

class TuneItemContainer extends StatelessWidget {
  const TuneItemContainer({super.key, required this.item});
  final TuneItemModel item;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          item.playSound();
        },
        child: Container(color: item.color),
      ),
    );
  }
}
