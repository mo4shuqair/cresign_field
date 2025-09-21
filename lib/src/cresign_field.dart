import 'package:cresign_field/cresign_field.dart';
import 'package:flutter/material.dart';

abstract class CresignField extends StatefulWidget {
  const CresignField({super.key, required this.params});

  final CresignFieldParams params;
  @override
  CresignFieldState createState();
}

abstract class CresignFieldState extends State<CresignField> {
  late final ErrorTextProvider errorTextProvider;
  late final FocusNode focusNode;

  @override
  void didUpdateWidget(covariant CresignField oldWidget) {
    if (oldWidget.params != widget.params) {
      setState(() {});
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void initState() {
    if (widget.params.focusNode == null) {
      focusNode = FocusNode();
    } else {
      focusNode = widget.params.focusNode!;
    }
    errorTextProvider = ErrorTextProvider(
      focusNode: focusNode,
      controller: widget.params.controller,
      validator: widget.params.validator,
      validationListener: widget.params.validationListener,
    );
    super.initState();
  }

  @override
  void dispose() {
    errorTextProvider.dispose();
    super.dispose();
  }

  Widget cresignFieldBuilder(BuildContext context);
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: errorTextProvider,
      builder: (context, child) => cresignFieldBuilder(context),
    );
  }
}
