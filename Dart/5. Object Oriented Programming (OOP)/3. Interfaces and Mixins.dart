// ==========================================================================
// DART STUDY MATERIAL - FYUGP FLUTTER COURSE
// MODULE 1: OBJECT ORIENTED PROGRAMMING (OOP) - INTERFACES & MIXINS
// ==========================================================================

void main() {
  print('--- INTERFACES & MIXINS IN DART ---\n');

  // 1. Implementing Interfaces
  print('1. Interfaces Demonstration:');
  var printer = SmartPrinter();
  printer.printDocument('Flutter_Study_Guide.pdf');
  printer.scanDocument('Invoice_091.png');
  print('');

  // 2. Applying Mixins
  print('2. Mixins Demonstration:');
  var developer = Developer('Abhinav');
  developer.performRole();
  print('');

  var architect = TechLead('Priya');
  architect.performRole();
}

// ------------------------------------------------------------------------
// 1. ABSTRACT CLASS & INTERFACE CONCEPT
// ------------------------------------------------------------------------
// Dart doesn't have an 'interface' keyword. Every class implicitly defines 
// an interface containing all the instance members of the class and of any 
// interfaces it implements.
// We usually use 'abstract class' to define an interface/blueprint.

abstract class Printable {
  void printDocument(String fileName); // Abstract method (no body)
}

abstract class Scannable {
  void scanDocument(String fileName);  // Abstract method (no body)
}

// A class can implement multiple interfaces.
// When we use 'implements', we MUST provide concrete implementations for 
// ALL methods defined in the interface(s).
class SmartPrinter implements Printable, Scannable {
  @override
  void printDocument(String fileName) {
    print('   SmartPrinter: Printing document "$fileName"...');
  }

  @override
  void scanDocument(String fileName) {
    print('   SmartPrinter: Scanning document "$fileName" to PDF...');
  }
}

// ------------------------------------------------------------------------
// 2. MIXIN CONCEPT
// ------------------------------------------------------------------------
// Mixins are a way of reusing a class's code in multiple class hierarchies 
// without needing multiple inheritance (which Dart doesn't support).
// Defined using the 'mixin' keyword. They cannot have constructors.

mixin CodingSkills {
  void writeCode() {
    print('   CodingSkills: Writing clean Dart and Flutter code.');
  }
}

mixin ManagementSkills {
  void manageTeam() {
    print('   ManagementSkills: Organizing sprints and managing team tasks.');
  }
}

// Parent class
class Person {
  String name;
  Person(this.name);
}

// Developer is a Person 'with' CodingSkills mixin
class Developer extends Person with CodingSkills {
  Developer(String name) : super(name);

  void performRole() {
    print('   Developer: $name');
    writeCode(); // Invokes mixin method directly
  }
}

// TechLead is a Person 'with' both CodingSkills AND ManagementSkills mixins
class TechLead extends Person with CodingSkills, ManagementSkills {
  TechLead(String name) : super(name);

  void performRole() {
    print('   TechLead: $name');
    writeCode();   // Invokes method from CodingSkills mixin
    manageTeam();  // Invokes method from ManagementSkills mixin
  }
}
