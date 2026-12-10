# Task: Online Shopping Management System

## Objective
Develop an Online Shopping Management System using TypeScript. Implement OOP concepts, abstraction, encapsulation, interfaces, namespaces, modules, and generics.

## Application Requirements

### 1. Abstract Class – User
Create an abstract class `User` with:
- Properties: `userId`, `name`, `email`.
- Abstract method: `displayRole()`.
- Concrete method: `login()`.

### 2. Inheritance
Create two classes:
- `Customer` extends `User`.
- `Admin` extends `User`.

Implement `displayRole()` differently in both classes.

### 3. Interface
Create an interface `ProductOperations` with:
- `addProduct()`
- `updateProduct()`
- `deleteProduct()`

Implement this interface in an `Admin` class.

### 4. Encapsulation
Create a `Product` class with:
- Private properties: `productId`, `productName`, `price`.
- Public getter and setter methods.
- Validate that the product price cannot be negative.

### 5. Method Overloading
In the `Customer` class, implement an overloaded method `placeOrder()`:

- `placeOrder(productName: string)`
- `placeOrder(productName: string, quantity: number)`
- `placeOrder(productName: string, quantity: number, couponCode: string)`

Display the order details based on the arguments received.

### 6. Access Specifiers
Demonstrate:
- `public` – accessible everywhere.
- `private` – accessible only within the class.
- `protected` – accessible within the class and subclasses.

### 7. Abstraction
Use the abstract class `User` and its abstract method `displayRole()` to hide implementation details and enforce implementation in child classes.

### 8. Generics
Create a generic class `Storage<T>` with:
- `addItem(item: T)`
- `getItem(index: number): T`
- `getAllItems(): T[]`

Use it to store different types of data:
- Products
- Customers
- Orders

### 9. Namespace
Create a namespace called `ShoppingUtils` containing:
- `calculateDiscount()`
- `calculateTotal()`
- `generateOrderId()`

Use these utility methods in the application.

### 10. Modules – Import and Export
Organize the application into separate TypeScript files.

Suggested folder structure:

```text
OnlineShopping/
│
├── src/
│   ├── models/
│   │   ├── User.ts
│   │   ├── Customer.ts
│   │   ├── Admin.ts
│   │   └── Product.ts
│   │
│   ├── interfaces/
│   │   └── ProductOperations.ts
│   │
│   ├── generics/
│   │   └── Storage.ts
│   │
│   ├── utils/
│   │   └── ShoppingUtils.ts
│   │
│   └── main.ts
│
├── tsconfig.json
└── package.json
```

Use `export` to expose classes, interfaces and functions, and `import` to access them in other files.

## Expected Output

1. Admin should be able to add, update and delete products.
2. Customer should be able to view products and place orders.
3. Different users should display their respective roles.
4. Method overloading should support all three order formats.
5. Product details should be protected using encapsulation.
6. Generic storage should manage products, customers and orders.
7. Shopping utility methods should calculate discounts and totals.
8. All modules should work together through imports and exports.



**Important:** Do not use JavaScript. Implement the complete application using TypeScript only.