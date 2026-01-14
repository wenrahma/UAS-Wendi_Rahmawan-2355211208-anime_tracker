import 'package:flutter/material.dart';

class RatingWidget extends StatefulWidget {
  final double initialValue;
  final ValueChanged<double> onChanged;

  const RatingWidget({
    super.key,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  State<RatingWidget> createState() => _RatingWidgetState();
}

class _RatingWidgetState extends State<RatingWidget> {
  late double value;

  @override
  void initState() {
    super.initState();
    value = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Rating: ${value.toStringAsFixed(1)}'),
        Slider(
          min: 0,
          max: 10,
          divisions: 20,
          value: value,
          label: value.toStringAsFixed(1),
          onChanged: (v) {
            setState(() => value = v);
            widget.onChanged(v);
          },
        ),
      ],
    );
  }
}
