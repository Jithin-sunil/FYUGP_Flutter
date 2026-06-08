// ==========================================================================
// DART STUDY MATERIAL - FYUGP FLUTTER COURSE
// MODULE 2: ASYNCHRONOUS PROGRAMMING - ISOLATES
// ==========================================================================

import 'dart:isolate';
import 'dart:async';

void main() async {
  print('--- ISOLATES IN DART ---\n');

  // 1. WHAT IS AN ISOLATE?
  // By default, Dart code runs in a single-threaded isolate called the "Main Isolate".
  // Unlike traditional threads, Isolates have their own separate heaps of memory.
  // Since memory is not shared, there are no race conditions, locks, or mutexes.
  // For CPU-heavy work (e.g., parsing huge JSONs, resizing images), running on the main
  // isolate will freeze the UI. We spawn a new isolate to execute this work in parallel.

  // ------------------------------------------------------------------------
  // Spawning an Isolate and Communicating
  // ------------------------------------------------------------------------
  print('Main Isolate: Starting heavy calculation in a spawned isolate...');

  // ReceivePort is used by the main isolate to listen for messages sent by the spawned isolate.
  ReceivePort mainReceivePort = ReceivePort();

  // Spawn a new isolate, passing the entry point function and our mainSendPort.
  // The SendPort is obtained from ReceivePort.
  Isolate childIsolate = await Isolate.spawn(
    heavyCalculationIsolate, 
    mainReceivePort.sendPort
  );

  // We await the first message from the spawned isolate.
  // It sends back the calculated result.
  var result = await mainReceivePort.first;
  
  print('Main Isolate: Received calculation result = $result');

  // Clean up and terminate the isolate when done to free resources.
  childIsolate.kill(priority: Isolate.beforeNextEvent);
  mainReceivePort.close();
  print('Main Isolate: Child Isolate killed and ReceivePort closed.');
}

// ------------------------------------------------------------------------
// Spawned Isolate Entry Point Function
// ------------------------------------------------------------------------
// The entry point for a spawned isolate must be a top-level or static function.
// It receives a SendPort as an argument to communicate back.
void heavyCalculationIsolate(SendPort sendPort) {
  print('   [Child Isolate]: Running CPU-heavy loop...');
  
  int sum = 0;
  // Simulating an intensive computational task
  for (int i = 0; i < 100000000; i++) {
    sum += i;
  }
  
  print('   [Child Isolate]: Calculation done. Sending result back.');
  
  // Send the result back to the main isolate
  sendPort.send(sum);
}
