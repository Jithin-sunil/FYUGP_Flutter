// ==========================================================================
// DART PRACTICAL WORK 2: OBJECT ORIENTED PROGRAMMING (OOP)
// Goal: Create classes, constructors, inheritance, interfaces, and mixins
// to practice reusable and structured code design.
// ==========================================================================

void main() {
  print('--- WORK 2: VEHICLE MANAGEMENT SYSTEM (OOP) ---\n');

  // 1. Instantiating a regular Car subclass object
  print('1. Creating a standard gasoline car:');
  Car gasolineCar = Car('Toyota', 'Camry', 2022);
  gasolineCar.startEngine();
  gasolineCar.displayDetails();
  print('');

  // 2. Instantiating an advanced ElectricCar subclass object
  // ElectricCar inherits from Car, implements Autopilot, and uses Electric mixin.
  print('2. Creating an advanced Electric Autonomous Car:');
  ElectricCar tesla = ElectricCar('Tesla', 'Model S', 2023, 100);
  
  // Method from base class Vehicle/Car
  tesla.startEngine(); 
  
  // Method from Electric mixin
  tesla.chargeBattery();
  
  // Method overridden from Autopilot interface
  tesla.enableAutopilot();
  
  // Display detailed vehicle specifications
  tesla.displayDetails();
}

// ------------------------------------------------------------------------
// 1. BASE CLASS (Vehicle)
// ------------------------------------------------------------------------
class Vehicle {
  String brand;
  int year;

  // Constructor with initializer parameters
  Vehicle(this.brand, this.year);

  void startEngine() {
    print('   [Vehicle] Engine started for $brand.');
  }
}

// ------------------------------------------------------------------------
// 2. INHERITANCE (Car inherits from Vehicle)
// ------------------------------------------------------------------------
class Car extends Vehicle {
  String model;

  // Constructor calling the parent (super) constructor using initializer list
  Car(String brand, this.model, int year) : super(brand, year);

  // Overriding a parent method
  @override
  void startEngine() {
    print('   [Car] Ignite spark plugs... Engine started for $brand $model.');
  }

  void displayDetails() {
    print('   Details: $year $brand $model');
  }
}

// ------------------------------------------------------------------------
// 3. MIXIN (Electric capability)
// ------------------------------------------------------------------------
// A mixin is a way to reuse code across different classes without parent-child nesting.
// It cannot have constructors.
mixin Electric {
  int batteryLevel = 100;

  void chargeBattery() {
    batteryLevel = 100;
    print('   [Electric Mixin] Battery charged to 100%.');
  }

  void showBattery() {
    print('   [Electric Mixin] Battery level: $batteryLevel%');
  }
}

// ------------------------------------------------------------------------
// 4. INTERFACE / ABSTRACT CLASS (Autopilot)
// ------------------------------------------------------------------------
// Since Dart doesn't have an explicit 'interface' keyword, abstract classes
// are commonly used as interfaces to define method signatures/blueprints.
abstract class Autopilot {
  void enableAutopilot();
}

// ------------------------------------------------------------------------
// 5. CLASS COMBINING ALL CONCEPTS (ElectricCar)
// ------------------------------------------------------------------------
// ElectricCar:
// - Inherits core fields/methods from Car (extends Car)
// - Integrates state/behavior from Electric (with Electric)
// - Conforms to the contract of Autopilot (implements Autopilot)
class ElectricCar extends Car with Electric implements Autopilot {
  int maxRange;

  // Constructor
  ElectricCar(String brand, String model, int year, this.maxRange)
      : super(brand, model, year);

  // Overriding parent method
  @override
  void startEngine() {
    print('   [ElectricCar] System check OK... Motor ready silently.');
  }

  // Implementing the Autopilot interface contract
  @override
  void enableAutopilot() {
    print('   [Autopilot Interface] Autopilot enabled. Hands on the wheel!');
  }

  // Overriding displayDetails to include Electric/Autopilot specific details
  @override
  void displayDetails() {
    super.displayDetails();
    print('   Electric Info: Range: ${maxRange} miles | Battery Level: $batteryLevel%');
  }
}
