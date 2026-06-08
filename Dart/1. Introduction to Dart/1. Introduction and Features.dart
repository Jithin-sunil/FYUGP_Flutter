// ==========================================================================
// DART STUDY MATERIAL - FYUGP FLUTTER COURSE
// MODULE 1: DART FUNDAMENTALS - INTRODUCTION AND KEY FEATURES
// ==========================================================================

// Line-by-line explanation of the entry point and execution model:

// The main() function is the absolute entry point of every Dart program.
// Execution starts here. 'void' indicates that this function does not return any value.
void main() {
  // Print statements output text to the console, followed by a newline.
  print('================================================================');
  print('Welcome to Dart Study Material for FYUGP Flutter Development!');
  print('================================================================\n');

  // Let's print out the core characteristics of Dart that make it unique.
  
  // 1. DART IS STRONGLY AND STATICALLY TYPED
  // Dart enforces type safety. A variable's type is known at compile time.
  // This helps catch errors early in development rather than at runtime.
  String languageName = 'Dart'; // Declaring a variable of type String.
  print('Language Name: $languageName'); // Using string interpolation ($) to embed variables in strings.

  // 2. CLIENT-OPTIMIZED LANGUAGE FOR FAST APPS
  // Dart is specifically optimized for client-side development (User Interfaces).
  // It provides smooth UI transitions, smooth animations, and high performance.

  // 3. WHY DART IS CRITICAL FOR FLUTTER:
  // Let's explain why Google chose Dart for Flutter:
  
  // A. AOT (Ahead-Of-Time) Compilation:
  // Dart compiles to native machine code (ARM/x64) for production.
  // This makes Flutter apps start up extremely fast and run at 60fps (or 120fps).
  print('- AOT Compilation ensures super-fast startup and smooth UI rendering.');

  // B. JIT (Just-In-Time) Compilation:
  // During development, Dart compiles code on the fly.
  // This powers Flutter\'s "Hot Reload" feature, allowing developers to see code changes in sub-seconds.
  print('- JIT Compilation powers Flutter\'s famous "Hot Reload" feature.');

  // C. Single-Threaded Event Loop:
  // Dart executes code in a single thread called an "Isolate" using an event loop.
  // This prevents issues like race conditions or UI lag due to thread contention/locking,
  // making it much easier to build responsive user interfaces.
  print('- Single-Threaded execution prevents lock contention and guarantees UI responsiveness.');

  // D. Garbage Collection:
  // Dart utilizes a generational garbage collector optimized for short-lived objects (like Flutter Widgets).
  // This ensures smooth rendering without frame drops when UI rebuilds occur.
  print('- Optimized Garbage Collector handles widget rebuilding efficiently.');
}
