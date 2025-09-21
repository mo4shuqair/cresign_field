import 'package:flutter/material.dart';

import 'typedef.dart';

class ValidationStateTracker {
  /// stores [ValidationListener] for each [AppField] registered with [ValidationStateTracker]
  /// Either by [ValidationStateTracker.byValues] or [ValidationStateTracker.length]
  final List<ValidationListener> _listeners = [];

  /// store validation state for each [AppField] registered with [ValidationStateTracker]
  /// Either by [ValidationStateTracker.byValues] or [ValidationStateTracker.length]
  late ValueNotifier<List<bool>> formValidationNotifier;

  ValidationStateTracker.byValues(List<bool> defaultValues) {
    formValidationNotifier = ValueNotifier(defaultValues);
    _initListeners(defaultValues.length);
  }

  ValidationStateTracker.length(int length) {
    formValidationNotifier = ValueNotifier(List.generate(length, (_) => false));
    _initListeners(length);
  }

  Function(bool) validationListener(int index) => _listeners[index];

  void _initListeners(int length) {
    for (int i = 0; i < length; i++) {
      _listeners.add((valid) {
        setValidationValue(i, valid);
      });
    }
  }

  void setValidationValue(int index, bool valid) {
    final oldValues = formValidationNotifier.value;
    if (valid != oldValues[index]) {
      final newValues = List<bool>.from(oldValues);
      newValues[index] = valid;
      formValidationNotifier.value = newValues;
    }
  }

  bool get isValid => !formValidationNotifier.value.any((e) => e == false);

  void dispose() {
    formValidationNotifier.dispose();
  }
}
