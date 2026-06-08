// ==========================================================================
// DART STUDY MATERIAL - FYUGP FLUTTER COURSE
// MODULE 1: CONTROL FLOW - LOOPS AND ITERABLES
// ==========================================================================

void main() {
  print('--- LOOPS & ITERATION IN DART ---\n');

  // ------------------------------------------------------------------------
  // 1. Standard 'for' Loop
  // ------------------------------------------------------------------------
  // Used when the number of iterations is known beforehand.
  // Structure: for (initialization; condition; increment/decrement)
  print('1. Standard for loop (0 to 4):');
  for (int i = 0; i < 5; i++) {
    print('   Iteration index: $i');
  }
  print('');

  // ------------------------------------------------------------------------
  // 2. 'while' Loop
  // ------------------------------------------------------------------------
  // Used when the condition is checked BEFORE entering the loop.
  // The loop runs as long as the condition remains true.
  print('2. while loop (countdown):');
  int count = 3;
  while (count > 0) {
    print('   Countdown: $count');
    count--; // Decrement the loop counter to avoid infinite loops
  }
  print('');

  // ------------------------------------------------------------------------
  // 3. 'do-while' Loop
  // ------------------------------------------------------------------------
  // Guarantees that the code block inside is executed AT LEAST ONCE.
  // The condition is checked AFTER running the code block.
  print('3. do-while loop (runs at least once):');
  int number = 10;
  do {
    print('   Value is: $number (Even though condition is false from start)');
    number++;
  } while (number < 5); // Condition is false because 11 is not less than 5
  print('');

  // ------------------------------------------------------------------------
  // 4. 'for-in' Loop (Iterable-Specific)
  // ------------------------------------------------------------------------
  // Best suited for traversing collections like Lists, Sets, or Maps.
  // Automatically handles bounds and retrieves each item.
  print('4. for-in loop over a List:');
  List<String> frameworks = ['Flutter', 'React Native', 'SwiftUI', 'Jetpack Compose'];
  for (String framework in frameworks) {
    print('   Framework: $framework');
  }
  print('');

  // ------------------------------------------------------------------------
  // 5. 'forEach' Loop (Iterable-Specific Method)
  // ------------------------------------------------------------------------
  // A higher-order method available on iterables. It takes an anonymous function.
  // Extremely common in Flutter for iterating over data lists.
  print('5. forEach method (using fat arrow function syntax):');
  frameworks.forEach((framework) => print('   Fast print: $framework'));
  print('');

  // ------------------------------------------------------------------------
  // 6. Loop Control Statements: 'break' and 'continue'
  // ------------------------------------------------------------------------
  // break: Terminates the loop immediately.
  // continue: Skips the rest of the current iteration and jumps to the next one.
  print('6. break and continue inside a loop:');
  for (int i = 1; i <= 5; i++) {
    if (i == 2) {
      print('   Skipping index 2 using continue');
      continue; // Skips printing 2
    }
    if (i == 4) {
      print('   Stopping loop at index 4 using break');
      break; // Stops the loop entirely
    }
    print('   Number: $i');
  }
}
