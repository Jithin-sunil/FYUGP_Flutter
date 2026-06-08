// ==========================================================================
// DART STUDY MATERIAL - FYUGP FLUTTER COURSE
// MODULE 1: OBJECT ORIENTED PROGRAMMING (OOP) - INHERITANCE & POLYMORPHISM
// ==========================================================================

void main() {
  print('--- INHERITANCE & POLYMORPHISM IN DART ---\n');

  // 1. Instantiating a Subclass (Dog)
  print('1. Creating a Dog object (subclass of Animal):');
  Dog dog = Dog('Rex', 'Golden Retriever');
  dog.makeSound(); // Dog overrides the makeSound() method
  dog.displayDetails();
  print('');

  // 2. Instantiating another Subclass (Cat)
  print('2. Creating a Cat object (subclass of Animal):');
  Cat cat = Cat('Whiskers');
  cat.makeSound(); // Cat overrides the makeSound() method
  print('');

  // 3. Demonstrating Polymorphism
  // Polymorphism allows us to refer to subclass objects using a superclass reference.
  // The program dynamically calls the correct overridden method at runtime.
  print('3. Polymorphism in action (List of Animals):');
  List<Animal> animals = [
    Dog('Buddy', 'German Shepherd'),
    Cat('Luna'),
    Animal('Generic Animal')
  ];

  for (Animal animal in animals) {
    print('   Animal name: ${animal.name}');
    // The exact implementation of makeSound() is decided at runtime (dynamic binding)
    animal.makeSound();
  }
}

// ------------------------------------------------------------------------
// Superclass (Parent Class)
// ------------------------------------------------------------------------
class Animal {
  String name;

  // Constructor
  Animal(this.name);

  // Method to be overridden
  void makeSound() {
    print('   The animal makes a generic sound.');
  }
}

// ------------------------------------------------------------------------
// Subclass 1: Dog (Inherits from Animal)
// ------------------------------------------------------------------------
class Dog extends Animal {
  String breed;

  // Subclass Constructor
  // The 'super' keyword calls the parent class constructor to initialize 'name'.
  Dog(String name, this.breed) : super(name);

  // Method Overriding
  // '@override' annotation indicates that this method overrides the superclass method.
  // This is an example of runtime polymorphism.
  @override
  void makeSound() {
    print('   The dog barks: Woof! Woof!');
  }

  // Specific method only available in Dog class
  void displayDetails() {
    print('   Dog details: Name = $name, Breed = $breed');
  }
}

// ------------------------------------------------------------------------
// Subclass 2: Cat (Inherits from Animal)
// ------------------------------------------------------------------------
class Cat extends Animal {
  // Subclass Constructor calling the super constructor
  Cat(String name) : super(name);

  // Overriding makeSound()
  @override
  void makeSound() {
    print('   The cat meows: Meow~');
  }
}
