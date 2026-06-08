// ==========================================================================
// DART PRACTICAL WORK 1: COLLECTIONS (LISTS & MAPS)
// Goal: Write a program to store, display, and update data using collections.
// ==========================================================================

void main() {
  print('--- WORK 1: STUDENT RECORD MANAGEMENT SYSTEM ---\n');

  // ------------------------------------------------------------------------
  // Step 1: Initializing the Collection
  // ------------------------------------------------------------------------
  // We use a List of Maps to store multiple structured student profiles.
  // Each map acts as a key-value record for a single student.
  List<Map<String, dynamic>> studentList = [
    {
      'id': 'S101',
      'name': 'Adithya',
      'marks': [80, 85, 90],
      'course': 'Flutter'
    },
    {
      'id': 'S102',
      'name': 'Fathima',
      'marks': [92, 88, 95],
      'course': 'Dart'
    },
    {
      'id': 'S103',
      'name': 'John',
      'marks': [70, 65, 80],
      'course': 'Flutter'
    }
  ];

  // ------------------------------------------------------------------------
  // Step 2: Displaying Initial Data
  // ------------------------------------------------------------------------
  print('1. Initial Student Records:');
  displayStudents(studentList);
  print('');

  // ------------------------------------------------------------------------
  // Step 3: Storing (Adding) New Data
  // ------------------------------------------------------------------------
  print('2. Adding a New Student...');
  Map<String, dynamic> newStudent = {
    'id': 'S104',
    'name': 'Meera',
    'marks': [85, 90, 88],
    'course': 'Dart'
  };
  studentList.add(newStudent); // add() appends the new map to our list
  displayStudents(studentList);
  print('');

  // ------------------------------------------------------------------------
  // Step 4: Updating Existing Data
  // ------------------------------------------------------------------------
  print('3. Updating Marks for student "John"...');
  updateStudentMarks(studentList, 'John', [85, 78, 82]);
  displayStudents(studentList);
  print('');

  // ------------------------------------------------------------------------
  // Step 5: Removing/Deleting Data
  // ------------------------------------------------------------------------
  print('4. Removing Student with ID "S101"...');
  // removeWhere() removes all items in the collection that match the predicate/condition
  studentList.removeWhere((student) => student['id'] == 'S101');
  displayStudents(studentList);
  print('');

  // ------------------------------------------------------------------------
  // Step 6: Calculating and Displaying Averages
  // ------------------------------------------------------------------------
  print('5. Final Performance Summary:');
  displayPerformanceSummary(studentList);
}

// ------------------------------------------------------------------------
// HELPER FUNCTIONS FOR COLLECTION MANIPULATION
// ------------------------------------------------------------------------

// Function to print out the student records nicely
void displayStudents(List<Map<String, dynamic>> list) {
  // Check if the list is empty first
  if (list.isEmpty) {
    print('   No records found.');
    return;
  }

  // Iterate over each student Map in the List using a standard for-in loop
  for (var student in list) {
    print('   ID: ${student['id']} | Name: ${student['name']} | Course: ${student['course']} | Marks: ${student['marks']}');
  }
}

// Function to find a student by name and update their list of marks
void updateStudentMarks(List<Map<String, dynamic>> list, String name, List<int> newMarks) {
  bool found = false;
  
  // Traverse the list to find the student
  for (var student in list) {
    if (student['name'].toString().toLowerCase() == name.toLowerCase()) {
      student['marks'] = newMarks; // Update the marks value in the map
      print('   [Success] Marks updated for $name.');
      found = true;
      break; // Exit the loop since we found the match
    }
  }

  if (!found) {
    print('   [Error] Student named "$name" not found.');
  }
}

// Function to calculate and print the average marks of all students
void displayPerformanceSummary(List<Map<String, dynamic>> list) {
  for (var student in list) {
    List<int> marks = List<int>.from(student['marks']);
    
    // Calculate sum using the fold() list method or a standard loop
    int total = marks.fold(0, (sum, item) => sum + item);
    double average = total / marks.length;

    // Output results formatted to 2 decimal places
    print('   Student: ${student['name']} | Average: ${average.toStringAsFixed(2)}');
  }
}
