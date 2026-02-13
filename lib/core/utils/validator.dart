class Validators {
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value)) {
      return 'Ensure that you’re entering the correct email';
    }

    return null;
  }

  static String? mobile(String? value) {
    if (value == null || value.isEmpty) {
      return 'Mobile number is required';
    }

    final mobileRegex = RegExp(r'^\d{10}$');

    if (!mobileRegex.hasMatch(value)) {
      return 'Invalid mobile number';
    }

    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    return null;
  }
}
