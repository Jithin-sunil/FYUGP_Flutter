// ==========================================================================
// DART PRACTICAL WORK 3: EXCEPTION HANDLING
// Goal: Write Dart programs using try, catch, and finally blocks to
// understand structured error handling.
// ==========================================================================

void main() {
  print('--- WORK 3: ROBUST ERROR HANDLING PRACTICE ---\n');

  // ------------------------------------------------------------------------
  // Case 1: Catching Standard Parsing Exceptions
  // ------------------------------------------------------------------------
  print('1. Handling Input Format Parsing Exceptions:');
  String invalidNumberInput = "102A"; // Contains character, will fail to parse
  
  try {
    // int.parse throws a FormatException if input is not a valid integer literal
    int parsedValue = int.parse(invalidNumberInput);
    print('   Parsed Value: $parsedValue');
  } on FormatException catch (exception, stackTrace) {
    // Catching specific FormatException and printing explanation
    print('   [Exception] Unable to parse "$invalidNumberInput" to integer.');
    print('   [Error Type] $exception');
    // StackTrace helps trace the origin of the exception in execution log
    print('   [Stacktrace Snippet] ${stackTrace.toString().split('\n')[0]}');
  } finally {
    // Finally block is executed regardless of exception occurrences
    print('   [Finally] Parse attempt completed.');
  }
  print('');

  // ------------------------------------------------------------------------
  // Case 2: Custom Exception Throwing & Handling
  // ------------------------------------------------------------------------
  print('2. Running Age Verification (Custom Exception):');
  
  // Test Case A: Valid Age
  try {
    print('   Validating age 21...');
    verifyVotingAge(21);
  } catch (e) {
    print('   Error: $e');
  }

  // Test Case B: Invalid Age (will throw Custom Exception)
  try {
    print('   Validating age 15...');
    verifyVotingAge(15);
  } on InvalidAgeException catch (e) {
    // Catch the custom exception explicitly
    print('   [Custom Exception Caught] User ineligible: ${e.errorMessage()}');
  } finally {
    print('   [Finally] Age verification process closed.');
  }
}

// ------------------------------------------------------------------------
// Custom Exception Definition
// ------------------------------------------------------------------------
class InvalidAgeException implements Exception {
  final int age;
  final String message;

  InvalidAgeException(this.age, this.message);

  String errorMessage() {
    return 'InvalidAgeException: Age $age is invalid. Reason: $message';
  }
}

// Function that validates age requirements
void verifyVotingAge(int age) {
  if (age < 18) {
    // Triggering the exception using the 'throw' keyword
    throw InvalidAgeException(age, 'User must be 18 years or older to vote.');
  } else {
    print('   [Success] Registration successful. You are eligible to vote.');
  }
}
