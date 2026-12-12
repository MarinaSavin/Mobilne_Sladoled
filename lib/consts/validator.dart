class MyValidators {
  static String? displayNamevalidator(String? displayName) {
    final name = displayName?.trim() ?? '';
    if (name.isEmpty) return 'Unesi ime i prezime';
    if (name.length < 3 || name.length > 20) {
      return 'Ime mora imati od 3 do 20 znakova';
    }
    return null;
  }

  static String? emailValidator(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Unesi email adresu';
    if (!RegExp(r'^[^\s@]+@[^\s@.]+(\.[^\s@.]+)+$').hasMatch(email)) {
      return 'Unesi ispravnu email adresu';
    }
    return null;
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.trim().isEmpty) return 'Unesi lozinku';
    if (value.length < 6) return 'Lozinka mora imati najmanje 6 znakova';
    return null;
  }

  static String? repeatPasswordValidator({String? value, String? password}) {
    if (value == null || value.isEmpty) return 'Ponovi lozinku';
    if (value != password) return 'Lozinke se ne poklapaju';
    return null;
  }
}
