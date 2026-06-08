// ==========================================================================
// DART STUDY MATERIAL - FYUGP FLUTTER COURSE
// MODULE 1: OBJECT ORIENTED PROGRAMMING (OOP) - CLASSES & OBJECTS
// ==========================================================================

void main() {
  print('--- CLASSES, OBJECTS & ENCAPSULATION IN DART ---\n');

  // 1. Instantiating objects using the default/parameterized constructor
  print('1. Parameterized Constructor:');
  var emp1 = Employee('Aravind', 50000.0);
  emp1.displayInfo();
  print('');

  // 2. Using Named Constructor
  print('2. Named Constructor:');
  var emp2 = Employee.intern('Sneha');
  emp2.displayInfo();
  print('');

  // 3. Demonstrating Encapsulation (Private Fields, Getters, and Setters)
  // In Dart, private members are library-private, meaning they are private to
  // the file they are defined in. A leading underscore '_' makes them private.
  print('3. Getters and Setters:');
  var bankAcc = BankAccount('ACC10293', 1000.0);
  
  // Accessing value using a Getter
  print('   Account Number: ${bankAcc.accountNumber}');
  print('   Initial Balance: \$${bankAcc.balance}');

  // Depositing money using standard method
  bankAcc.deposit(500.0);

  // Modifying value using Setter
  // The setter checks for valid data (e.g. balance cannot be negative)
  bankAcc.balance = 2000.0; // Accessing setter
  print('   Updated Balance: \$${bankAcc.balance}');
  
  // Trying to set an invalid balance
  bankAcc.balance = -500.0; // Setter will reject this and print a warning
  print('   Final Balance: \$${bankAcc.balance}');
}

// ------------------------------------------------------------------------
// Employee Class definition
// ------------------------------------------------------------------------
class Employee {
  // Instance Variables (Fields)
  String name;
  double salary;

  // 1. Parameterized Constructor
  // Dart provides a shorthand syntax "this.name" to directly assign parameters to fields.
  Employee(this.name, this.salary);

  // 2. Named Constructor
  // Dart doesn't support method/constructor overloading. Instead, it uses Named Constructors.
  // This named constructor initializes an intern with a fixed salary of 10000.
  Employee.intern(String name) 
      : this.name = name, 
        this.salary = 10000.0; // Initializer list

  // Method to display employee details
  void displayInfo() {
    print('   Employee: $name, Salary: \$${salary}');
  }
}

// ------------------------------------------------------------------------
// BankAccount Class demonstrating Encapsulation
// ------------------------------------------------------------------------
class BankAccount {
  // Private fields (denoted by leading underscore '_')
  // Private variables cannot be accessed directly from outside this file (or library).
  final String _accountNumber; 
  double _balance;

  // Constructor
  BankAccount(this._accountNumber, this._balance);

  // Getter for _accountNumber (Read-Only access)
  String get accountNumber => _accountNumber;

  // Getter for _balance
  double get balance => _balance;

  // Setter for _balance (Controls how balance can be modified)
  set balance(double newBalance) {
    if (newBalance >= 0) {
      _balance = newBalance;
    } else {
      print('   [Warning] Cannot set negative balance!');
    }
  }

  // Method to deposit money (safe business logic interface)
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print('   Deposited: \$${amount}. New balance: \$${_balance}');
    }
  }
}
