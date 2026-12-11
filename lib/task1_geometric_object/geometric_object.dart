/// Base class for geometric objects.
///
/// [color] is the color name of the object and [filled] indicates whether
/// the object is filled with that color.
class GeometricObject {
  String color;
  bool filled;

  /// Creates an object with the default values (`white`, not filled).
  ///
  /// The same constructor also accepts the two arguments, which keeps the
  /// "no-argument" and "argument" constructor requirement in one Dart
  /// constructor (Dart does not support constructor overloading).
  GeometricObject([this.color = 'white', this.filled = false]);

  @override
  String toString() => 'GeometricObject: color = $color, filled = $filled';
}
