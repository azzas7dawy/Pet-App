
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomizableSearchBar extends StatefulWidget {
  final double width;
  final double height;
  final Color backgroundColor;
  final double borderRadius;
  final String hintText;
  final Color hintColor;
  final Color iconColor;
  final EdgeInsetsGeometry padding;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onSearchPressed;
  final VoidCallback? onFilterPressed;
  final bool showFilterIcon;
  final TextEditingController? controller;

  const CustomizableSearchBar({
    Key? key,
    this.width = 355,
    this.height = 42,
    this.backgroundColor = const Color(0xFFF6F6F6),
    this.borderRadius = 12,
    this.hintText = 'Search',
    this.hintColor = Colors.grey,
    this.iconColor = Colors.grey,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
    this.onChanged,
    this.onSearchPressed,
    this.onFilterPressed,
    this.showFilterIcon = true,
    this.controller,
  }) : super(key: key);

  @override
  _CustomizableSearchBarState createState() => _CustomizableSearchBarState();
}

class _CustomizableSearchBarState extends State<CustomizableSearchBar> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
      child: Padding(
        padding: widget.padding,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Search Section
            Expanded(
              child: SizedBox(
                height: 24,
                child: Row(
                  children: [
                    // Search Icon
                    GestureDetector(
                      onTap: widget.onSearchPressed,
                      child: Icon(
                        Icons.search,
                        size: 20,
                        color: widget.iconColor,
                      ),
                    ),
                    
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        onChanged: widget.onChanged,
                        decoration: InputDecoration(
                          hintText: widget.hintText,
                          border: InputBorder.none,
                          hintStyle: TextStyle(
                            color: widget.hintColor,
                            fontSize: 14,
                          ),
                          contentPadding: EdgeInsets.zero,
                          isDense: true,
                        ),
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            if (widget.showFilterIcon)
              GestureDetector(
                onTap: widget.onFilterPressed,
                child: Icon(
                  Icons.filter_list,
                  size: 20,
                  color: widget.iconColor,
                ),
              ),
          ],
        ),
      ),
    );
  }
}