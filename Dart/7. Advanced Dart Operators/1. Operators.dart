// ==========================================================================
// DART STUDY MATERIAL - FYUGP FLUTTER COURSE
// MODULE 2: ADVANCED DART OPERATORS
// ==========================================================================

void main() {
  print('--- ADVANCED DART OPERATORS ---\n');

  // ------------------------------------------------------------------------
  // 1. Integer Division Operator (~/)
  // ------------------------------------------------------------------------
  // Standard division (/) in Dart always returns a double (e.g., 5 / 2 = 2.5).
  // Integer division (~/) divides and truncates the decimal part, returning an int.
  print('1. Integer Division (~/):');
  int intDivisionResult = 5 ~/ 2;
  print('   5 ~/ 2 = $intDivisionResult (returns int, drops decimal parts)');
  print('');

  // ------------------------------------------------------------------------
  // 2. Null-Aware Operators (??, ?., ??=)
  // ------------------------------------------------------------------------
  print('2. Null-Aware Operators:');

  // A. Null-aware Member Access (?.)
  // If the object on the left is null, it returns null instead of throwing a crash.
  String? nullableString; // Holds a String or null (type must end with '?')
  print('   nullableString?.length = ${nullableString?.length}'); // prints null

  // B. Null-Coalescing Operator (??)
  // If the left expression is not null, returns its value; otherwise, returns the right value.
  String nameToPrint = nullableString ?? 'Guest User';
  print('   nameToPrint (using ??): $nameToPrint'); // Guest User

  // C. Null-Aware Assignment Operator (??=)
  // Assigns value to the variable ONLY if it is currently null.
  nullableString ??= 'Alice'; // Since nullableString was null, it gets assigned 'Alice'
  print('   nullableString after ??= : $nullableString'); // Alice
  
  nullableString ??= 'Bob'; // Since nullableString is now 'Alice' (not null), assignment is ignored
  print('   nullableString after second ??= : $nullableString'); // Alice
  print('');

  // ------------------------------------------------------------------------
  // 3. Cascade Notation (..) and Null-Aware Cascade (?..)
  // ------------------------------------------------------------------------
  // Cascade notation allows you to perform a sequence of operations on the same object
  // without repeating the object name, returning the object itself.
  print('3. Cascade Notation (..):');
  
  // Standard way:
  // var buffer = StringBuffer();
  // buffer.write('Hello ');
  // buffer.write('World');
  //
  // Cascade way:
  var message = StringBuffer()
    ..write('Hello ')
    ..write('World ')
    ..write('from Dart!');
  print('   StringBuffer contents: $message');

  // Null-aware cascade (?..)
  // Begins the cascade sequence only if the receiver is not null.
  StringBuffer? nullableBuffer;
  nullableBuffer?..write('This will not crash nor execute because buffer is null');
  print('   Nullable buffer cascade output: $nullableBuffer');
  print('');

  // ------------------------------------------------------------------------
  // 4. Spread Operator (...) and Null-Aware Spread (...?)
  // ------------------------------------------------------------------------
  // The spread operator inserts multiple values of a collection into another collection.
  print('4. Spread Operator (...):');
  
  var listA = [1, 2, 3];
  var listB = [0, ...listA, 4, 5]; // Inserts contents of listA directly into listB
  print('   listB after spread: $listB');

  // Null-aware spread (...?)
  // Inserts elements from a collection only if that collection is not null.
  List<int>? nullableList;
  var listC = [100, ...?nullableList, 200];
  print('   listC with null-aware spread: $listC'); // [100, 200]
  print('');

  // ------------------------------------------------------------------------
  // 5. Fat Arrow Syntax (=>)
  // ------------------------------------------------------------------------
  // Shorthand for writing small, one-line functions.
  print('5. Fat Arrow Operator (=>):');
  int multiplyResult = multiply(6, 7);
  print('   6 * 7 = $multiplyResult');
}

// Inline function definition using the fat arrow syntax
int multiply(int x, int y) => x * y;
