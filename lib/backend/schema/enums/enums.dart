import 'package:collection/collection.dart';

enum TipoUsuario {
  administrador,
  usuario,
  gerente,
}

enum ImageSize {
  x600,
  x100,
}

extension FFEnumExtensions<T extends Enum> on T {
  String serialize() => name;
}

extension FFEnumListExtensions<T extends Enum> on Iterable<T> {
  T? deserialize(String? value) =>
      firstWhereOrNull((e) => e.serialize() == value);
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (TipoUsuario):
      return TipoUsuario.values.deserialize(value) as T?;
    case (ImageSize):
      return ImageSize.values.deserialize(value) as T?;
    default:
      return null;
  }
}
