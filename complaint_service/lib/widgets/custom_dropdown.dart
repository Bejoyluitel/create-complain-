import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomDropdown extends StatelessWidget {
  final String label;
  final String? value;
  final List<String> items;
  final Function(String?) onChanged;
  final bool requiredField;

  const CustomDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    this.requiredField = true,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: (value != null && value!.isNotEmpty) ? value : null,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700]),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        filled: true,
        fillColor: Colors.grey.shade50,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
      isExpanded: true,
      icon: const Icon(Icons.arrow_drop_down, color: Colors.black54),
      items: items.map((e) => DropdownMenuItem<String>(
        value: e,
        child: Text(e, style: GoogleFonts.roboto(fontSize: 14)),
      )).toList(),
      validator: requiredField ? (val) => val == null || val.isEmpty ? "Required" : null : null,
      onChanged: onChanged,
    );
  }
}
