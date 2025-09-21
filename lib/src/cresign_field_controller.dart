import 'cresign_field.dart';

class CresignFieldController {
  CresignFieldState? state;

  void setState(CresignFieldState state) {
    this.state = state;
  }

  void validate() {
    state?.errorTextProvider.validate(forceValidate: true);
  }

  void dispose() {
    state = null;
  }
}
