// ==========================================================================
// DART STUDY MATERIAL - FYUGP FLUTTER COURSE
// MODULE 2: ASYNCHRONOUS PROGRAMMING - FUTURES & ASYNC/AWAIT
// ==========================================================================

// Future and asynchronous APIs are part of the 'dart:async' core library.
import 'dart:async';

// We make the main() function async so we can use the 'await' keyword inside it.
void main() async {
  print('--- FUTURES & ASYNC/AWAIT IN DART ---\n');

  // 1. Simulating a delayed asynchronous task
  print('Step 1: Starting simulation of user data fetch...');
  
  // Calling the async function and waiting for it to complete.
  // 'await' pauses execution of main() until the Future finishes and returns its value.
  String userData = await fetchUserData();
  print('Step 3: Fetched Data: $userData');
  print('');

  // 2. Handling Errors in Futures using try-catch
  print('Step 4: Fetching product catalog (this will fail)...');
  try {
    String catalog = await fetchProductCatalog();
    print('Catalog: $catalog');
  } catch (error) {
    print('   Error caught: $error');
  }
  print('');

  // 3. FLUTTER INTEGRATION CONCEPT: FutureBuilder
  print('Step 5: Conceptual Explanation of FutureBuilder in Flutter:');
  print('   In Flutter, you cannot block the UI thread waiting for a Future (e.g. using await in build method).');
  print('   Instead, Flutter provides a Widget called FutureBuilder.');
  print('   It takes two main arguments:');
  print('     - future: The Future you want to watch.');
  print('     - builder: A function that rebuilds the UI based on the state of the Future.');
  print('   The builder is called with an AsyncSnapshot, which allows you to inspect:');
  print('     - snapshot.connectionState: waiting, active, or done.');
  print('     - snapshot.hasData: if true, you can display the data using snapshot.data.');
  print('     - snapshot.hasError: if true, you can display the error.');
  print('   This ensures a smooth UI where a loading spinner is shown while fetching, and data appears automatically when ready.');
}

// ------------------------------------------------------------------------
// Asynchronous Function Definitions
// ------------------------------------------------------------------------

// A function that returns a Future. It must be marked with the 'async' modifier.
// The return type is Future<T> where T is the type of the value returned in the future.
Future<String> fetchUserData() {
  // Future.delayed creates a future that completes after a specified duration.
  // Here, we simulate a 2-second delay to mimic a network API request.
  return Future.delayed(Duration(seconds: 2), () {
    print('Step 2: [Delayed task executed after 2 seconds]');
    return 'User Profile: Aravind, Age: 22';
  });
}

// An asynchronous function that throws an error after a delay
Future<String> fetchProductCatalog() async {
  // We use await inside to wait for a delay before throwing the exception
  await Future.delayed(Duration(seconds: 1));
  throw Exception('Failed to load product catalog (Server Timeout).');
}
