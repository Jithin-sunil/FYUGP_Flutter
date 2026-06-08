// ==========================================================================
// DART STUDY MATERIAL - FYUGP FLUTTER COURSE
// MODULE 1: COLLECTIONS - LISTS AND MAPS
// ==========================================================================

void main() {
  print('--- COLLECTIONS (LISTS & MAPS) IN DART ---\n');

  // ------------------------------------------------------------------------
  // 1. Lists (Ordered Collections / Array equivalent)
  // ------------------------------------------------------------------------
  print('1. LIST OPERATIONS:');
  
  // Declaring a strongly-typed List of Strings
  List<String> fruits = ['Apple', 'Banana', 'Orange'];
  print('   Initial List: $fruits');

  // Adding items to a List
  fruits.add('Mango');
  fruits.addAll(['Grape', 'Pineapple']);
  print('   After Adding Items: $fruits');

  // Accessing elements by index (0-indexed)
  print('   First element: ${fruits[0]}');
  print('   Total count (length): ${fruits.length}');

  // Removing elements
  fruits.remove('Banana'); // Removes by value
  fruits.removeAt(2);      // Removes by index
  print('   After Removing Items: $fruits');

  // Iterating over a List
  print('   Iterating using for-in:');
  for (String fruit in fruits) {
    print('     - $fruit');
  }
  print('');

  // ------------------------------------------------------------------------
  // 2. Maps (Unordered Key-Value Pairs / Dictionary equivalent)
  // ------------------------------------------------------------------------
  print('2. MAP OPERATIONS:');

  // Declaring a Map with String keys and dynamic values
  Map<String, dynamic> student = {
    'name': 'Rahul',
    'age': 21,
    'course': 'FYUGP Flutter',
    'isGraduate': false
  };
  print('   Initial Map: $student');

  // Accessing values using keys
  print("   Student's Name: ${student['name']}");

  // Adding or Updating key-value pairs
  student['grade'] = 'A';        // Adds a new key 'grade'
  student['age'] = 22;           // Updates value for existing key 'age'
  print('   After Adding/Updating: $student');

  // Checking if a key exists
  print("   Contains key 'email'? ${student.containsKey('email')}");

  // Removing a key-value pair
  student.remove('isGraduate');
  print('   After removing key \'isGraduate\': $student');

  // Iterating over a Map
  print('   Iterating over Map Entries (Key-Value pairs):');
  student.forEach((key, value) {
    print('     Key: $key, Value: $value');
  });
}
