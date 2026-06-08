// ==========================================================================
// DART STUDY MATERIAL - FYUGP FLUTTER COURSE
// MODULE 2: ASYNCHRONOUS PROGRAMMING - STREAMS
// ==========================================================================

import 'dart:async';

void main() async {
  print('--- STREAMS IN DART ---\n');

  // A Stream is a source of asynchronous events. It delivers values over time.
  // Think of a Future as a single request returning a single value, 
  // and a Stream as a continuous data pipe (like a chat feed, sensor data, or audio stream).

  // ------------------------------------------------------------------------
  // 1. Consuming a Stream using 'await for'
  // ------------------------------------------------------------------------
  print('1. Consuming Stream using await for:');
  
  // Call the countStream generator function
  Stream<int> numStream = countStream(5);

  // We can use the await for loop to pause and wait for each item as it is yielded.
  await for (int val in numStream) {
    print('   Received count: $val');
  }
  print('   Stream consumption complete!\n');

  // ------------------------------------------------------------------------
  // 2. Consuming a Stream using 'listen()'
  // ------------------------------------------------------------------------
  print('2. Subscribing to Stream using listen():');
  
  Stream<int> numStream2 = countStream(3);

  // The listen method sets up callbacks for events:
  // - onData: Called when a new value is emitted by the stream.
  // - onError: Called when an error is emitted.
  // - onDone: Called when the stream has finished emitting events and closed.
  StreamSubscription<int> subscription = numStream2.listen(
    (value) {
      print('   [listen] Data received: $value');
    },
    onError: (err) {
      print('   [listen] Error occurred: $err');
    },
    onDone: () {
      print('   [listen] Stream subscription done!');
    },
  );

  // Wait for the subscription to complete so the console logs print in order.
  await subscription.asFuture();
  print('');

  // ------------------------------------------------------------------------
  // 3. Programmatic Stream Creation using StreamController
  // ------------------------------------------------------------------------
  print('3. Using StreamController to manually manage a Stream:');
  
  // Create a controller. By default, Streams are Single-Subscription 
  // (only one listener is allowed).
  final controller = StreamController<String>();

  // Get the stream and register a listener
  final stream = controller.stream;
  stream.listen((message) {
    print('   Controller Stream received message: $message');
  });

  // Manually add events to the stream
  controller.add('Welcome to Flutter Course!');
  controller.add('Learning Streams...');
  
  // Wait a small moment to let the listener print
  await Future.delayed(Duration(milliseconds: 100));

  // Remember to always close your StreamController to prevent memory leaks!
  await controller.close();
  print('   StreamController closed.');
}

// ------------------------------------------------------------------------
// Stream Generator Function Definition
// ------------------------------------------------------------------------

// A generator function that yields values over time.
// It is marked with 'async*' and returns a Stream.
// The 'yield' keyword is used to emit a value and continue executing.
Stream<int> countStream(int max) async* {
  for (int i = 1; i <= max; i++) {
    // Wait for 500 milliseconds before yielding each number
    await Future.delayed(Duration(milliseconds: 500));
    yield i; // Emits the current number to the stream listener
  }
}
