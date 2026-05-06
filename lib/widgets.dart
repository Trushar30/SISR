import 'package:flutter/material.dart';

// -- Constants --
const primaryColor = Color(0xFF10B981);
const bgColor = Color(0xFFF8F9FA);
const surfaceColor = Color(0xFFFFFFFF);
const textColor = Color(0xFF111827);
const textGrey = Color(0xFF6B7280);

// -- Widgets --
class CustomBtn extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final IconData? icon;
  final bool isPrimary;

  const CustomBtn({super.key, required this.text, required this.onTap, this.icon, this.isPrimary = true});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary ? primaryColor : Colors.white,
        foregroundColor: isPrimary ? Colors.white : textColor,
        elevation: 0,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: isPrimary ? BorderSide.none : const BorderSide(color: Color(0xFFE5E7EB)),
        ),
      ),
      child: icon == null 
        ? Text(text, style: const TextStyle(fontWeight: FontWeight.bold))
        : Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, size: 20), const SizedBox(width: 8), Text(text, style: const TextStyle(fontWeight: FontWeight.bold))]),
    );
  }
}

class CustomInput extends StatelessWidget {
  final String label;
  final String hint;
  final TextInputType type;
  final TextEditingController? controller;
  final void Function(String)? onChanged;

  const CustomInput({super.key, required this.label, required this.hint, this.type = TextInputType.text, this.controller, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty) ...[
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          const SizedBox(height: 6),
        ],
        TextField(
          controller: controller,
          keyboardType: type,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: surfaceColor,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
          ),
        ),
      ],
    );
  }
}

class StatusBadge extends StatelessWidget {
  final String status;
  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color c = primaryColor;
    if (status == 'Low') c = Colors.orange;
    if (status == 'Out') c = Colors.red;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: c.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20)),
      child: Text(status, style: TextStyle(color: c, fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }
}
