// ==========================================================================
// DART PRACTICAL WORK 4: CONTROL STATEMENTS & FUNCTIONS
// Goal: Write programs using if-else, switch, loops, and functions with
// optional/named parameters to master Dart execution flow.
// ==========================================================================

void main() {
  print('--- WORK 4: SHOPPING ORDER CHECKOUT PROCESSOR ---\n');

  // 1. Defining lists of items purchased
  List<double> itemPrices = [12.5, 45.0, 9.99, 120.0];
  print('1. Items in cart: $itemPrices');

  // 2. Using loop to calculate subtotal
  double subtotal = 0.0;
  for (double price in itemPrices) {
    subtotal += price; // adding up each item price
  }
  print('   Subtotal calculated using loop: \$${subtotal.toStringAsFixed(2)}');
  print('');

  // 3. Applying if-else logic to determine discount rate
  double discountRate = 0.0;
  if (subtotal >= 150.0) {
    discountRate = 0.15; // 15% discount for orders above 150
    print('   Discount applied: 15% (Subtotal >= \$150)');
  } else if (subtotal >= 50.0) {
    discountRate = 0.05; // 5% discount for orders above 50
    print('   Discount applied: 5% (Subtotal >= \$50)');
  } else {
    print('   Discount applied: 0% (Subtotal < \$50)');
  }
  
  double discountAmount = subtotal * discountRate;
  double discountedPrice = subtotal - discountAmount;
  print('');

  // 4. Processing Payment Fees using switch statement
  String paymentMethod = 'CreditCard'; 
  double processingFee = getPaymentFee(paymentMethod);
  print('2. Selected Payment: $paymentMethod');
  print('   Processing Fee: \$${processingFee.toStringAsFixed(2)}');
  print('');

  // 5. Invoking functions with Named & Optional Parameters
  print('3. Invoking final pricing calculation function:');
  
  // Call 1: Using only required/named parameter
  double finalTotal1 = calculateFinalTotal(
    subtotal: discountedPrice,
    processingFee: processingFee,
  );
  print('   Final Order Total (Standard tax): \$${finalTotal1.toStringAsFixed(2)}');

  // Call 2: Customizing optional taxRate named parameter
  double finalTotal2 = calculateFinalTotal(
    subtotal: discountedPrice,
    processingFee: processingFee,
    taxRate: 0.08, // Overrides default taxRate of 0.05
  );
  print('   Final Order Total (8% tax): \$${finalTotal2.toStringAsFixed(2)}');
  print('');

  // Call 3: Invoking optional positional parameters function
  print('4. Applying coupon code using optional positional parameters:');
  applyCoupon(discountedPrice, 'SAVE10'); // couponCode provided
  applyCoupon(discountedPrice);           // couponCode omitted (null)
}

// ------------------------------------------------------------------------
// FUNCTION DEFINITIONS WITH VARIED PARAMETER STYLES
// ------------------------------------------------------------------------

// A. Function using Switch-Case block
double getPaymentFee(String method) {
  switch (method) {
    case 'CreditCard':
      return 2.50;
    case 'PayPal':
      return 1.80;
    case 'BankTransfer':
      return 0.00;
    default:
      return 1.00; // default processing charge
  }
}

// B. Function with Named and Default Parameters
// 'subtotal' and 'processingFee' are required named parameters.
// 'taxRate' is a named parameter with a default value of 0.05.
double calculateFinalTotal({
  required double subtotal,
  required double processingFee,
  double taxRate = 0.05,
}) {
  double tax = subtotal * taxRate;
  return subtotal + tax + processingFee;
}

// C. Function with Optional Positional Parameter
// NOTE: Dart does not allow a single function to mix optional positional [args]
// and optional named {args} in the same parameter list.
// Here, 'couponCode' is optional. If not passed, it evaluates to null.
void applyCoupon(double totalAmount, [String? couponCode]) {
  if (couponCode != null) {
    print('   [Coupon Applied] Code "$couponCode" processed for amount \$${totalAmount.toStringAsFixed(2)}');
  } else {
    print('   [No Coupon] Processing original amount \$${totalAmount.toStringAsFixed(2)}');
  }
}
