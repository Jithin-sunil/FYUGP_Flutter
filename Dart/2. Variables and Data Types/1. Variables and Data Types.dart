// ==========================================================================
// DART STUDY MATERIAL - FYUGP FLUTTER COURSE
// MODULE 1: VARIABLES AND DATA TYPES
// ==========================================================================

void main() {
  print('--- VARIABLES & DATA TYPES IN DART ---\n');

  // ------------------------------------------------------------------------
  // 1. Explicitly Typed Variables
  // ------------------------------------------------------------------------
  // When we specify the exact data type, the compiler enforces that only values
  // of this type can be stored in the variable.

  // int: Represents integer values (whole numbers)
  int age = 20; 
  print('1. Integer Value: $age');

  // double: Represents fractional/decimal values
  double percentage = 85.5; 
  print('2. Double Value: $percentage');

  // String: Represents text sequences (enclosed in single or double quotes)
  String studentName = 'Aravind'; 
  print('3. String Value: $studentName');

  // bool: Represents boolean state (true or false)
  bool isEnrolled = true; 
  print('4. Boolean Value: $isEnrolled');

  // num: Superclass of both int and double (can store either)
  num temperature = 36; // currently holds an int
  print('5. num Value (int): $temperature');
  temperature = 36.6; // can be re-assigned to a double
  print('6. num Value (double): $temperature\n');

  // ------------------------------------------------------------------------
  // 2. Type Inference with 'var'
  // ------------------------------------------------------------------------
  // Dart can infer the type of a variable based on the initial value assigned to it.
  // Once the type is inferred, it cannot be changed. This is NOT dynamic typing.

  var course = 'Flutter Development'; // Inferred as String at compile-time
  print('7. Inferred Course (String): $course');
  
  // The line below would cause a compile-time error:
  // course = 101; // Error: A value of type 'int' can't be assigned to 'String'

  // ------------------------------------------------------------------------
  // 3. Dynamic Typing with 'dynamic'
  // ------------------------------------------------------------------------
  // If you want a variable to change its type dynamically during runtime, use 'dynamic'.
  // Use 'dynamic' sparingly as it bypasses static type checks.

  dynamic dynamicVariable = 'Hello from FYUGP!'; 
  print('8. Dynamic Value (String): $dynamicVariable');

  dynamicVariable = 42; // Now stores an integer
  print('9. Dynamic Value (int): $dynamicVariable');

  dynamicVariable = true; // Now stores a boolean
  print('10. Dynamic Value (bool): $dynamicVariable\n');

  // ------------------------------------------------------------------------
  // 4. Constants: 'final' vs 'const'
  // ------------------------------------------------------------------------
  // Both final and const prevent a variable from being reassigned.
  
  // final: A run-time constant. Its value is evaluated when accessed at runtime.
  // It can be initialized with data that is only available at runtime (like current time).
  final DateTime currentTime = DateTime.now();
  print('11. final Constant (evaluated at runtime): $currentTime');

  // const: A compile-time constant. Its value must be fixed and known at compile-time.
  // A const variable is implicitly final.
  const double pi = 3.14159;
  print('12. const Constant (fixed at compile time): $pi');

  // Try reassigning (uncommenting either line below will cause a compile error):
  // currentTime = DateTime.now(); // Error: final variable can only be set once.
  // pi = 3.14;                    // Error: Constant variables can't be assigned a value.
}
