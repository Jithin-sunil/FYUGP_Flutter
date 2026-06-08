// ==========================================================================
// DART STUDY MATERIAL - FYUGP FLUTTER COURSE
// MODULE 1: FUNCTIONS AND PARAMETERS
// ==========================================================================

void main() {
  print('--- FUNCTIONS & PARAMETERS IN DART ---\n');

  // 1. Positional Parameters
  // Parameters must be passed in the exact order they are declared.
  print('1. Positional Parameters:');
  describeUser('Alice', 25);
  print('');

  // 2. Optional Positional Parameters
  // Parameters enclosed in brackets [] are optional.
  // They must be declared after mandatory positional parameters.
  // If not provided, they evaluate to null (unless given a default value).
  print('2. Optional Positional Parameters:');
  greetUser('Bob'); // Greet without greeting string
  greetUser('Charlie', 'Good Morning'); // Greet with custom greeting string
  print('');

  // 3. Named Parameters (Optional by default)
  // Parameters enclosed in curly braces {} are named.
  // The caller must specify the parameter name when passing arguments.
  // The order of arguments does not matter.
  print('3. Named Parameters:');
  configureServer(port: 8080, host: '127.0.0.1'); 
  configureServer(host: 'localhost'); // port defaults to 3000
  print('');

  // 4. Required Named Parameters
  // Prepending the parameter with 'required' ensures the caller must supply it.
  print('4. Required Named Parameters:');
  createUserAccount(username: 'dev_user', email: 'dev@example.com');
  print('');

  // 5. Fat Arrow Syntax (=>)
  // Shorthand syntax for functions that contain only a single expression.
  // It implicitly returns the result of the expression.
  print('5. Fat Arrow Syntax:');
  int sumResult = add(15, 25);
  print('   15 + 25 = $sumResult');
}

// ------------------------------------------------------------------------
// Function Definitions
// ------------------------------------------------------------------------

// 1. Standard function with Positional Parameters
// 'name' and 'age' are mandatory positional parameters.
void describeUser(String name, int age) {
  print('   Name: $name, Age: $age');
}

// 2. Function with Optional Positional Parameter and Default Value
// 'greeting' is optional. If not passed, it defaults to 'Hello'.
void greetUser(String name, [String greeting = 'Hello']) {
  print('   $greeting, $name!');
}

// 3. Function with Named Parameters and Default Value
// 'host' and 'port' are named. 'port' defaults to 3000 if not provided.
void configureServer({String host = 'localhost', int port = 3000}) {
  print('   Server configured at http://$host:$port');
}

// 4. Function with Required Named Parameters
// Both 'username' and 'email' must be passed explicitly by name.
void createUserAccount({required String username, required String email}) {
  print('   Account created for User: $username (Email: $email)');
}

// 5. Fat Arrow function
// Equivalent to:
// int add(int a, int b) {
//   return a + b;
// }
int add(int a, int b) => a + b;
