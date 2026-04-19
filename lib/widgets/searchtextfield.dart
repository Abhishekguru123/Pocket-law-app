import 'package:flutter/material.dart';

class SearchTextField extends StatefulWidget {
  final String hint;
  final Function(String)? onSearch; // callback for search submit
  final VoidCallback? onTap; // optional: called when user taps the field
  final bool readOnly; // if true, prevents keyboard and acts like launcher
  final TextEditingController? controller;


  const SearchTextField({
    super.key,
    this.hint = "",
    this.onSearch,
    this.onTap,
    this.readOnly = false,
    this.controller,

  });

  @override
  State<SearchTextField> createState() => _SearchTextFieldState();
}

class _SearchTextFieldState extends State<SearchTextField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();

    // If you need UI update for suffix icon when text changes
    _controller.addListener(() {
      if (mounted) setState(() {});
    });
  }

  void _performSearch() {
    final query = _controller.text.trim();
    if (widget.onSearch != null) widget.onSearch!(query);
  }

  @override
  void dispose() {
    // only dispose if controller was created here
    if (widget.controller == null) {
      _controller.dispose();
    } else {
      _controller.removeListener(() {});
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent, // ensures gesture receives taps
      onTap: () {
        if (widget.onTap != null) {
          widget.onTap!();
        }
        else if (widget.readOnly) {
          // default fallback: remove focus (no keyboard)
          FocusScope.of(context).unfocus();
        }
      },
      child: AbsorbPointer(
        absorbing: widget.readOnly,
        child: TextField(

          controller: _controller,
          readOnly: widget.readOnly,
          textInputAction: TextInputAction.search,
          onSubmitted: (value) => _performSearch(),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.normal,
            ),
            isDense: true,
            prefixIcon: const Icon(Icons.search, size: 22),
            suffixIcon: _controller.text.isNotEmpty
                ? IconButton(
              icon: const Icon(Icons.clear, size: 22),
              onPressed: () {
                _controller.clear();
                // also trigger a search with empty query if parent expects it
                if (widget.onSearch != null) widget.onSearch!('');
                if (mounted) setState(() {});
              },
            )
                : IconButton(
              icon: const Icon(Icons.search, size: 23),
              onPressed: _performSearch,
            ),

            contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Colors.grey.shade400),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Color(0xFF0B6EFD), width: 2),
            ),
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
//
// class SearchTextField extends StatefulWidget {
//   final String hint;
//   final Function(String)? onSearch; // callback for search submit
//   final VoidCallback? onTap; // optional: called when user taps the field
//   final bool readOnly; // if true, prevents keyboard and acts like launcher
//   final TextEditingController? controller;
//
//   const SearchTextField({
//     super.key,
//     this.hint = "Search...",
//     this.onSearch,
//     this.onTap,
//     this.readOnly = false,
//     this.controller,
//   });
//
//   @override
//   State<SearchTextField> createState() => _SearchTextFieldState();
// }
//
// class _SearchTextFieldState extends State<SearchTextField> {
//   late final TextEditingController _controller;
//   @override
//   void initState() {
//     super.initState();
//     _controller = widget.controller ?? TextEditingController();
//   }
//
//   void _performSearch() {
//     final query = _controller.text.trim();
//     if (widget.onSearch != null) widget.onSearch!(query);
//   }
//
//   @override
//   void dispose() {
//     if (widget.controller == null) _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // Wrap in GestureDetector so onTap works even if readOnly is true
//     return GestureDetector(
//       onTap: () {
//         if (widget.onTap != null) {
//           widget.onTap!();
//         } else if (widget.readOnly) {
//           // default: do nothing if readOnly and no onTap provided
//           FocusScope.of(context).unfocus();
//         }
//       },
//       child: TextField(
//         controller: _controller,
//         readOnly: widget.readOnly,
//         textInputAction: TextInputAction.search,
//         onSubmitted: (value) => _performSearch(),
//         decoration: InputDecoration(
//           hintText: widget.hint,
//           hintStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
//             fontSize: 15,
//             fontWeight: FontWeight.normal,
//           ),
//           isDense: true,
//           suffixIcon: IconButton(
//             icon: const Icon(Icons.search, size: 23),
//             onPressed: _performSearch,
//           ),
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(15),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(15),
//             borderSide: BorderSide(color: Colors.grey.shade400),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(15),
//             borderSide: const BorderSide(color: Color(0xFF0B6EFD), width: 2),
//           ),
//         ),
//       ),
//     );
//   }
// }
