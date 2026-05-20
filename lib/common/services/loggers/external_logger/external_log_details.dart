class ExternalLogDetails {
  const ExternalLogDetails._();

  static Map<String, dynamic> feature(String value) => {'feature': value};

  static Map<String, dynamic> operation(String value) => {'operation': value};

  static Map<String, dynamic> entityId(String name, Object? value) => {
    '${name}_id': value,
  };

  static Map<String, dynamic> flag(String name, bool value) => {name: value};

  static Map<String, dynamic> values(Map<String, dynamic> values) => {
    ...values,
  };
}
