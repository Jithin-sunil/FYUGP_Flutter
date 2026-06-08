// ==========================================================================
// DART STUDY MATERIAL - FYUGP FLUTTER COURSE
// MODULE 1: EXCEPTION HANDLING
// ==========================================================================

void main() {
  print('--- EXCEPTION HANDLING IN DART ---\n');

  // ------------------------------------------------------------------------
  // 1. Basic try-catch block
  // ------------------------------------------------------------------------
  print('1. Handling Division by Zero Exception:');
  try {
    // Attempting division by zero using integer division (~/)
    int result = 10 ~/ 0; 
    print('   Result: $result');
  } catch (e) {
    // Catch block handles any exception thrown inside the try block
    print('   Exception caught: $e');
  }
  print('');

  // ------------------------------------------------------------------------
  // 2. Specific Exception handling using the 'on' keyword
  // ------------------------------------------------------------------------
  // If you know the specific exception type that could be thrown, use 'on'.
  print('2. Specific Exception catching (on ... catch):');
  try {
    List<int> numbers = [1, 2, 3];
    print('   Accessing element: ${numbers[5]}'); // Out of range index
  } on RangeError catch (e) {
    // This block runs specifically for RangeError exceptions
    print('   Caught a RangeError: $e');
  } catch (e) {
    // Fallback catch block for all other types of exceptions
    print('   Caught general exception: $e');
  }
  print('');

  // ------------------------------------------------------------------------
  // 3. The 'finally' Block
  // ------------------------------------------------------------------------
  // The finally block is guaranteed to execute whether an exception occurs or not.
  // Useful for cleanup operations (e.g., closing database connections, files).
  print('3. Demonstrating finally block:');
  try {
    print('   [Try] Performing file open operation...');
    // Simulated work
  } catch (e) {
    print('   [Catch] Error occurred: $e');
  } finally {
    print('   [Finally] This block always runs. Closing file connection...');
  }
  print('');

  // ------------------------------------------------------------------------
  // 4. Custom Exceptions and the 'throw' keyword
  // ------------------------------------------------------------------------
  // You can define custom exceptions to represent application-specific errors
  // and trigger them using the 'throw' keyword.
  print('4. Custom Exceptions and Throwing:');
  try {
    print('   Attempting to withdraw \$1500 from Account.');
    withdrawMoney(1500.0, 1000.0); // Attempting to withdraw more than balance
  } on InsufficientFundsException catch (e) {
    print('   Custom Exception Handled: ${e.errorMessage()}');
  }
}

// ------------------------------------------------------------------------
// Custom Exception definition
// ------------------------------------------------------------------------
// A custom exception class implements the built-in 'Exception' class.
class InsufficientFundsException implements Exception {
  final String message;
  InsufficientFundsException(this.message);

  String errorMessage() {
    return 'InsufficientFundsException: $message';
  }
}

// Function that throws an exception
void withdrawMoney(double amountToWithdraw, double balance) {
  if (amountToWithdraw > balance) {
    // Throws the custom exception if withdrawal amount exceeds the balance
    throw InsufficientFundsException('Attempted to withdraw \$${amountToWithdraw} with balance \$${balance}.');
  } else {
    print('   Withdrawal successful! Remaining balance: \$${balance - amountToWithdraw}');
  }
}
