// ==========================================================================
// DART PRACTICAL WORK 5: ASYNCHRONOUS PROGRAMMING
// Goal: Implement Future, async/await, and Stream-based examples to master
// asynchronous operations and event streams.
// ==========================================================================

import 'dart:async';

void main() async {
  print('--- WORK 5: ASYNCHRONOUS OPERATIONS SIMULATOR ---\n');

  // ------------------------------------------------------------------------
  // Part 1: Futures and async/await
  // ------------------------------------------------------------------------
  print('1. Initiating User Authentication (Future)...');
  
  try {
    // Calling loginUser() which returns a Future. We 'await' the result.
    String authStatus = await loginUser('john_doe', 'password123');
    print('   Authentication Result: $authStatus');
  } catch (e) {
    print('   Error during login: $e');
  }
  print('');

  // ------------------------------------------------------------------------
  // Part 2: Handling Failures / Errors asynchronously
  // ------------------------------------------------------------------------
  print('2. Attempting Database Connection (Expected to fail)...');
  try {
    // This will trigger the exception block inside connectDatabase()
    await connectDatabase();
  } catch (error) {
    print('   Caught Async Error: $error');
  }
  print('');

  // ------------------------------------------------------------------------
  // Part 3: Streams (Continuous asynchronous data emission)
  // ------------------------------------------------------------------------
  print('3. Starting Real-time File Download Status (Stream):');

  // getDownloadProgress() returns a Stream of integers (representing percentage completed)
  Stream<int> downloadStream = getDownloadProgress();

  // Consuming stream events using 'await for' loop.
  // The loop blocks/waits at each iteration until the Stream emits the next value.
  await for (int percentage in downloadStream) {
    print('   Download Status: $percentage% completed...');
  }

  print('\n   All asynchronous operations completed successfully!');
}

// ------------------------------------------------------------------------
// ASYNCHRONOUS HELPER METHODS
// ------------------------------------------------------------------------

// A. Returns a Future string representing authentication status after a simulated delay
Future<String> loginUser(String username, String password) {
  // Returns a Future that resolves after 2 seconds
  return Future.delayed(Duration(seconds: 2), () {
    if (username == 'john_doe' && password == 'password123') {
      return 'Token: JWT_ACCESS_KEY_019283 | Status: SUCCESS';
    } else {
      throw Exception('Invalid username or password!');
    }
  });
}

// B. Simulates a database connection attempt that fails after a delay
Future<void> connectDatabase() async {
  // Wait for 1 second before throwing error
  await Future.delayed(Duration(seconds: 1));
  throw TimeoutException('Failed to establish database connection (Timeout).');
}

// C. Emits download percentages at regular intervals using a Stream
Stream<int> getDownloadProgress() async* {
  // The 'async*' modifier tells Dart this function returns a Stream.
  // The 'yield' keyword publishes values to the stream.
  
  for (int percent = 20; percent <= 100; percent += 20) {
    // Delay of 500ms between each progress report
    await Future.delayed(Duration(milliseconds: 500));
    yield percent; // Send percentage progress to the listener
  }
}
