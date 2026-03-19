class Person {
  Person({required this.name, required this.age});
  final String name;
  final int age;

  Person copyWith({String? name, int? age}) {
    return Person(name: name ?? this.name, age: age ?? this.age);
  }
}
