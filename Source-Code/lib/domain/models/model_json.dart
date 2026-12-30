typedef JsonObject = Map<String, Object?>;

String jsonString(JsonObject json, String key) {
  final value = json[key];
  if (value is! String) throw FormatException('Expected string at "$key".');
  return value;
}

int jsonInt(JsonObject json, String key) {
  final value = json[key];
  if (value is! int) throw FormatException('Expected integer at "$key".');
  return value;
}

List<String> jsonStrings(JsonObject json, String key) {
  final value = json[key];
  if (value is! List<Object?> || value.any((item) => item is! String)) {
    throw FormatException('Expected a string list at "$key".');
  }
  return List<String>.unmodifiable(value.cast<String>());
}

List<T> jsonObjects<T>(
  JsonObject json,
  String key,
  T Function(JsonObject) decode,
) {
  final value = json[key];
  if (value is! List<Object?>) {
    throw FormatException('Expected an object list at "$key".');
  }
  return List<T>.unmodifiable(
    value.map((item) {
      if (item is! Map<String, Object?>) {
        throw FormatException('Expected an object in "$key".');
      }
      return decode(item);
    }),
  );
}
