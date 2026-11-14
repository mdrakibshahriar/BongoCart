import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSearchBar extends StatelessWidget {
  final TextEditingController searchController;
  final ValueChanged<String>? onChanged;
  const CustomSearchBar({
    super.key,
    required this.searchController,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextFormField(
        autofocus: true,
        controller: searchController,
        decoration: InputDecoration().copyWith(
          contentPadding: EdgeInsets.only(left: 10),
          constraints: BoxConstraints(maxHeight: 35.h),
          prefixIcon: Icon(Icons.search_outlined),
          hintText: "Search your desires...",
          hintStyle: TextStyle(fontSize: 14),
          border: InputBorder.none,
          errorBorder: OutlineInputBorder(borderSide: BorderSide(width: 0.1)),
          enabledBorder: OutlineInputBorder(borderSide: BorderSide(width: 0.1)),
          focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 0.1)),
          focusColor: Colors.blue,
          enabled: true,
          hoverColor: Colors.blue,
        ),
        validator: (value) {
          if (value!.isEmpty) {
            return "reviews is missing!";
          }
          return null;
        },
        onChanged: (value) {
          if (onChanged != null) {
            onChanged!(value);
          }
        },
      ),
    );
  }
}
