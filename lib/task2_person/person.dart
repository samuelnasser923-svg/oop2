/// Base class for people in the school system.
class Person {
  String name;
  String address;

  Person(this.name, this.address);

  @override
  String toString() => '$name($address)';
}
