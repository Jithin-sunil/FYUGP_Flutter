// ==========================================================================
// DART STUDY MATERIAL - FYUGP FLUTTER COURSE
// MODULE 1: CONTROL FLOW - CONDITIONALS AND SWITCH STATEMENTS
// ==========================================================================

void main() {
  print('--- CONDITIONALS & SWITCH STATEMENTS IN DART ---\n');

  // ------------------------------------------------------------------------
  // 1. Conditional Statements (if, else if, else)
  // ------------------------------------------------------------------------
  // Used to execute different blocks of code based on conditions.
  // Conditions must evaluate to a boolean value (true or false).

  int score = 85;
  print('Student Score: $score');

  // Multi-way branching using if - else if - else
  if (score >= 90) {
    // Executes if score is 90 or above
    print('Grade: A (Excellent)');
  } else if (score >= 80) {
    // Executes if score is between 80 and 89 (inclusive)
    print('Grade: B (Good)');
  } else if (score >= 70) {
    // Executes if score is between 70 and 79 (inclusive)
    print('Grade: C (Satisfactory)');
  } else {
    // Executes if none of the above conditions are met
    print('Grade: F (Needs Improvement)');
  }

  // ------------------------------------------------------------------------
  // 2. Ternary Operator (condition ? expr1 : expr2)
  // ------------------------------------------------------------------------
  // A shorthand for if-else statement.
  bool passed = (score >= 50) ? true : false;
  print('Did the student pass? $passed\n');


  // ------------------------------------------------------------------------
  // 3. Switch Statements
  // ------------------------------------------------------------------------
  // Used to execute one code block from multiple options.
  // Highly optimized compared to complex if-else chains.
  // Note: Dart switch supports integers, strings, compile-time constants, and enums.

  String role = 'Editor';
  print('User Role: $role');

  switch (role) {
    case 'Admin':
      // Executed if role is 'Admin'
      print('Access level: Superuser. Full read, write, and delete permissions.');
      break; // break is used to exit the switch block once a match is found.

    case 'Editor':
      // Executed if role is 'Editor'
      print('Access level: Write permissions. Can modify content.');
      break;

    case 'Viewer':
      // Executed if role is 'Viewer'
      print('Access level: Read-only. Cannot modify content.');
      break;

    default:
      // Executed if no case matches the value of 'role'
      print('Access level: Guest. Limited view permissions.');
  }

  // ------------------------------------------------------------------------
  // 4. Switch Expressions (Modern Dart 3.x Feature)
  // ------------------------------------------------------------------------
  // Allows assigning values directly based on switch matching.
  // It is cleaner and guarantees exhaustive checking.
  
  String dayCode = 'MON';
  String dayName = switch (dayCode) {
    'MON' => 'Monday',
    'TUE' => 'Tuesday',
    'WED' => 'Wednesday',
    _ => 'Other Day' // '_' acts as the default case (wildcard)
  };
  print('\nDay Code: $dayCode -> Day Name: $dayName');
}
