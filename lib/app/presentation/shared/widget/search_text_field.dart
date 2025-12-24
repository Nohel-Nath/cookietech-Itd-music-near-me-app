
import 'package:music_near_me/app/presentation/shared/widget/custom_text_field.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';

class SearchTextField extends StatefulWidget {
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onSubmitted;
  final TextEditingController? controller;

  const SearchTextField({
    super.key,
    this.hintText,
    this.onChanged,
    this.onSubmitted,
    this.controller,
  });

  @override
  State<SearchTextField> createState() => _SearchTextFieldState();
}

class _SearchTextFieldState extends State<SearchTextField> {
  late final TextEditingController _textController;
  bool _isLocalController = false;

  @override
  void initState() {
    super.initState();
    _isLocalController = widget.controller == null;
    _textController = widget.controller ?? TextEditingController();
    _textController.addListener(_rebuild);
  }

  void _rebuild() => setState(() {});

  @override
  void didUpdateWidget(SearchTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      _textController.removeListener(_rebuild);
      if (_isLocalController) {
        _textController.dispose();
      }
      _isLocalController = widget.controller == null;
      _textController = widget.controller ?? TextEditingController();
      _textController.addListener(_rebuild);
    }
  }

  @override
  void dispose() {
    _textController.removeListener(_rebuild);
    if (_isLocalController) {
      _textController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomFormField(
      controller: _textController,
      hintText: widget.hintText,
      prefixIcon: Icon(Icons.search, color: context.color.primary),
      onChanged: widget.onChanged,
      onEditingComplete: widget.onSubmitted,
      maxLines: 1,
      suffixIcon:
          _textController.text.isNotEmpty
              ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _textController.clear();
                  widget.onChanged?.call('');
                },
              )
              : null,
    );
  }
}
