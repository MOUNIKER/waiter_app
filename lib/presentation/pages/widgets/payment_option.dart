import 'package:flutter/material.dart';

class PaymentOption extends StatelessWidget {
  final String label;
  final bool selected;
  const PaymentOption({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          Radio<bool>(
            value: true,
            groupValue: selected,
            onChanged: (_) {},
            activeColor: const Color(0xFF6C63FF),
          ),
          Text(label, style: TextStyle(color: selected ? const Color(0xFF6C63FF) : Colors.grey)),
        ],
      ),
    );
  }
}
