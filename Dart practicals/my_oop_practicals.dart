// oop_practicals.dart
// ✅ OOP Practicals in Dart – by Hussaini Musa

import 'dart:math';

// ------------------------------------------------------
// 1️⃣ Practical on Classes & Methods
class Student {
  String name;
  int age;
  String grade;

  Student(this.name, this.age, this.grade);

  void displayDetails() {
    print('👨‍🎓 Name: $name, Age: $age, Grade: $grade');
  }
}

// ------------------------------------------------------
// 2️⃣ Practical on Encapsulation
class BankAccount {
  String _accountHolder;
  double _balance = 0.0;

  BankAccount(this._accountHolder);

  // Getter
  String get accountHolder => _accountHolder;
  double get balance => _balance;

  // Setter
  set accountHolder(String newHolder) {
    _accountHolder = newHolder;
  }

  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print('💰 Deposited: \$${amount.toStringAsFixed(2)}');
    }
  }

  void withdraw(double amount) {
    if (amount <= _balance) {
      _balance -= amount;
      print('🏧 Withdrawn: \$${amount.toStringAsFixed(2)}');
    } else {
      print('⚠️ Insufficient funds.');
    }
  }
}

// ------------------------------------------------------
// 3️⃣ Practical on Inheritance
class Vehicle {
  String brand;
  int speed;

  Vehicle(this.brand, this.speed);

  void showInfo() => print('🚗 Vehicle: $brand, Speed: $speed km/h');
}

class Car extends Vehicle {
  String model;

  Car(String brand, int speed, this.model) : super(brand, speed);

  void showDetails() {
    print('🚘 Car: $brand $model, Speed: $speed km/h');
  }
}

// ------------------------------------------------------
// 4️⃣ Practical on Polymorphism
abstract class Shape {
  double calculateArea();
}

class Circle extends Shape {
  double radius;
  Circle(this.radius);

  @override
  double calculateArea() => pi * radius * radius;
}

class Rectangle extends Shape {
  double width, height;
  Rectangle(this.width, this.height);

  @override
  double calculateArea() => width * height;
}

// ------------------------------------------------------
// 5️⃣ Practical on Abstraction
abstract class Employee {
  void calculateSalary();
}

class FullTimeEmployee extends Employee {
  double monthlySalary;
  FullTimeEmployee(this.monthlySalary);

  @override
  void calculateSalary() {
    print('👔 Full-Time Employee Salary: \$${monthlySalary.toStringAsFixed(2)}');
  }
}

class PartTimeEmployee extends Employee {
  double hourlyRate;
  int hoursWorked;
  PartTimeEmployee(this.hourlyRate, this.hoursWorked);

  @override
  void calculateSalary() {
    double total = hourlyRate * hoursWorked;
    print('🕓 Part-Time Employee Salary: \$${total.toStringAsFixed(2)}');
  }
}

// ------------------------------------------------------
// 6️⃣ Practical on Mixins
mixin Logger {
  void logInfo(String message) {
    print('[${DateTime.now()}] INFO: $message');
  }
}

class FileManager with Logger {
  void saveFile(String fileName) {
    logInfo('File "$fileName" has been saved successfully.');
  }
}

class NetworkManager with Logger {
  void sendData(String data) {
    logInfo('Data "$data" sent to the server.');
  }
}

// ------------------------------------------------------
// 7️⃣ Practical on Singleton
class DatabaseConnection {
  static final DatabaseConnection _instance = DatabaseConnection._internal();

  DatabaseConnection._internal(); // Private constructor

  static DatabaseConnection get instance => _instance;

  void connect() {
    print('🔗 Connected to database successfully.');
  }
}

// ------------------------------------------------------
// 8️⃣ Practical on Factory Method
abstract class ShapeBase {
  void draw();
}

class CircleShape implements ShapeBase {
  @override
  void draw() => print('⚪ Drawing a Circle');
}

class SquareShape implements ShapeBase {
  @override
  void draw() => print('⬜ Drawing a Square');
}

class RectangleShape implements ShapeBase {
  @override
  void draw() => print('▭ Drawing a Rectangle');
}

class ShapeFactory {
  static ShapeBase createShape(String type) {
    switch (type.toLowerCase()) {
      case 'circle':
        return CircleShape();
      case 'square':
        return SquareShape();
      case 'rectangle':
        return RectangleShape();
      default:
        throw Exception('Unknown shape type');
    }
  }
}

// ------------------------------------------------------
// 🧩 MAIN FUNCTION
void main() {
  print('\n1️⃣ Classes & Methods');
  Student s1 = Student('Alice', 20, 'A');
  Student s2 = Student('Bob', 22, 'B');
  s1.displayDetails();
  s2.displayDetails();

  print('\n2️⃣ Encapsulation');
  BankAccount acc = BankAccount('Hussaini');
  acc.deposit(500);
  acc.withdraw(200);
  print('Account Holder: ${acc.accountHolder}, Balance: \$${acc.balance}');

  print('\n3️⃣ Inheritance');
  Vehicle v = Vehicle('Toyota', 180);
  v.showInfo();
  Car c = Car('Honda', 220, 'Civic');
  c.showDetails();

  print('\n4️⃣ Polymorphism');
  List<Shape> shapes = [Circle(5), Rectangle(4, 6)];
  for (var shape in shapes) {
    print('Area: ${shape.calculateArea().toStringAsFixed(2)}');
  }

  print('\n5️⃣ Abstraction');
  Employee e1 = FullTimeEmployee(5000);
  Employee e2 = PartTimeEmployee(20, 80);
  e1.calculateSalary();
  e2.calculateSalary();

  print('\n6️⃣ Mixins');
  FileManager fileMgr = FileManager();
  fileMgr.saveFile('report.pdf');
  NetworkManager netMgr = NetworkManager();
  netMgr.sendData('User data');

  print('\n7️⃣ Singleton');
  var db1 = DatabaseConnection.instance;
  var db2 = DatabaseConnection.instance;
  db1.connect();
  print('Same instance? ${db1 == db2}'); // true ✅

  print('\n8️⃣ Factory Method');
  ShapeBase shape1 = ShapeFactory.createShape('circle');
  ShapeBase shape2 = ShapeFactory.createShape('rectangle');
  shape1.draw();
  shape2.draw();

  print('\n✅ All OOP Practical Examples Completed Successfully!');
}
