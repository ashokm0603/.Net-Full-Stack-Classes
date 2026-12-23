# C# – Methods, Type Casting, Constructors and OOP Concepts

**Date:** 23-12-2026

## Task: Vehicle Rental Management System

### Objective

Develop a console-based Vehicle Rental Management System using C#
method parameters, method overloading, method overriding, type casting,
constructors, constructor chaining, classes, objects, fields,
properties, and inheritance.

## Application Setup

1. Create a C# Console Application named `VehicleRentalSystem`.
2. Create separate files for each class.
3. Implement all functionalities using console input and output.
4. Maintain proper naming conventions and code readability.

## Classes and Objects

Create the following classes:

- Vehicle
- Car
- Bike
- Truck
- Customer
- Rental
- RentalService
- Program

Establish inheritance between the Vehicle class and its subclasses.

### Class Hierarchy

              Vehicle
                 |
       -----------------------
       |         |           |
      Car       Bike        Truck

Create at least two objects for each vehicle type.

## Fields

Create the following fields inside the Vehicle class.

### Instance Fields

- vehicleId
- vehicleName
- registrationNumber
- rentalPricePerDay
- isAvailable

### Static Fields

- companyName
- totalVehicles
- totalBookings
- totalRevenue

### Constant Fields

- GST_RATE = 18
- MAX_RENTAL_DAYS = 30

### Readonly Fields

- registrationDate

Requirements:

- Demonstrate separate copies of instance fields.
- Demonstrate shared values of static fields.
- Initialize readonly fields using constructors.
- Access static fields using the class name.
- Update totalVehicles whenever a vehicle object is created.

## Properties

Implement the following types of properties in the required classes.

### 1. Read-Write Property

Property Name: `RentalPricePerDay`

- Use get and set accessors.
- Do not allow zero or negative rental prices.
- Display an appropriate validation message for invalid values.

### 2. Read-Only Property

Property Name: `VehicleId`

- Allow users to retrieve the vehicle ID.
- Do not allow modification from outside the class.
- Initialize the corresponding field using a constructor.

### 3. Write-Only Property

Property Name: `CustomerPin`

- Allow users to assign a sample customer PIN.
- Do not provide a get accessor.
- Validate that the PIN contains exactly four digits.
- Do not display the PIN in the console.

### 4. Auto-Implemented Properties

Create the following auto-implemented properties:

- VehicleName
- VehicleColor
- CustomerName
- CustomerEmail
- PhoneNumber

### 5. Init-Only Property

Property Name: `RegistrationNumber`

- Use get and init accessors.
- Allow initialization during object creation.
- Prevent modification after object initialization.

### 6. Computed Property

Property Name: `TotalRentalAmount`

Calculate the rental amount using an expression-bodied property.

Formula:

Total Rental Amount = Rental Price Per Day * Rental Days

Create another computed property named `GSTAmount`.

GST Amount = Total Rental Amount * GST Rate / 100

## Constructors

Implement the following constructor types and patterns.

### 1. Parameterless Constructor

- Initialize vehicle details with default values.
- Set vehicle availability to true.

### 2. Parameterized Constructor

Accept the following values:

- Vehicle ID
- Vehicle Name
- Rental Price Per Day

Initialize the corresponding fields using the constructor.

### 3. Copy Constructor

- Accept an existing Vehicle object as a parameter.
- Copy its vehicle configuration into a new object.
- Assign a new unique vehicle ID to the copied object.

### 4. Static Constructor

- Initialize the rental company name.
- Initialize static counters.
- Display a message when the Vehicle class is initialized.
- Observe how many times the static constructor executes.

### 5. Private Constructor

Create a separate class named `RentalConfiguration`.

- Declare a private constructor.
- Provide a static method to create and return an object.
- Prevent direct object creation from outside the class.

## this Keyword and Constructor Chaining

### this Keyword

- Use the same names for constructor parameters and instance fields.
- Differentiate instance fields from parameters using `this`.
- Access current object methods using `this`.

### Constructor Chaining

Create multiple constructors inside the Vehicle class:

- Vehicle()
- Vehicle(vehicleId, vehicleName)
- Vehicle(vehicleId, vehicleName, rentalPricePerDay)

Requirements:

- Use `this()` to invoke another constructor in the same class.
- Avoid duplicate initialization logic.
- Display messages to observe the constructor execution order.
- Ensure totalVehicles is incremented only once per object.

### Base Class Constructor

- Use the `base` keyword in Car, Bike, and Truck constructors.
- Initialize common vehicle information through the Vehicle
  class constructor.

## Method Parameters

### 1. out Parameter

Create a method named `CalculateRentalBill()`.

Accept the following parameters:

- Rental Price Per Day
- Number of Rental Days

Return the following values using out parameters:

- Base Rental Amount
- GST Amount
- Final Rental Amount

Example:

Rental Price Per Day : Rs. 1000
Rental Days          : 5
Base Rental Amount   : Rs. 5000
GST Amount           : Rs. 900
Final Rental Amount  : Rs. 5900

Implement the method using a void return type.

### 2. in Parameter

Create a method named `DisplayRentalPrice()`.

- Accept the rental price using the `in` keyword.
- Display the rental price inside the method.
- Demonstrate that the parameter cannot be reassigned
  inside the method.

### 3. Named Arguments

Create a method named `RegisterCustomer()`.

Accept the following parameters:

- customerName
- email
- phoneNumber
- age
- city

Call the method using named arguments in different orders.

### 4. params Parameter

Create a method named `CalculateTotalAdditionalCharges()`.

- Accept a variable number of decimal arguments using `params`.
- Calculate and return the total additional charges.

Example:

Additional Charges:

- Helmet Charge    : Rs. 100
- Insurance Charge : Rs. 500
- GPS Charge       : Rs. 200

Total Additional Charges: Rs. 800

Call the method with zero, two, three, and five arguments.

### 5. Optional Parameters

Create a method named `BookVehicle()`.

Accept the following parameters:

- vehicleId
- customerName
- rentalDays = 1
- insuranceRequired = false
- discountPercentage = 0

Requirements:

- Book a vehicle using only the required parameters.
- Book a vehicle by providing all parameters.
- Combine optional parameters with named arguments.
- Display the final booking information.

## Static and Non-Static Methods

### Static Methods

Implement the following methods:

| Method | Responsibility |
|--------|----------------|
| DisplayCompanyDetails() | Display rental company information |
| DisplayStatistics() | Display total vehicles, bookings and revenue |
| CalculateGST(amount) | Calculate GST amount |
| ValidateRentalDays(days) | Validate the rental duration |

### Non-Static Methods

Implement the following methods:

| Method | Responsibility |
|--------|----------------|
| DisplayVehicleDetails() | Display individual vehicle information |
| RentVehicle() | Mark the vehicle as rented |
| ReturnVehicle() | Mark the vehicle as available |
| CalculateRental(days) | Calculate vehicle rental amount |
| UpdateRentalPrice(price) | Update the rental price |

Access static methods using the class name and non-static
methods using objects.

## Method Overloading

Create a class named `RentalService`.

Implement method overloading based on the following variations.

### 1. Variation in Number of Parameters

Create overloaded methods named `CalculateBill()`.

- CalculateBill(decimal price)
- CalculateBill(decimal price, int days)
- CalculateBill(decimal price, int days, decimal discount)

### 2. Variation in Data Types

Create overloaded methods named `SearchVehicle()`.

- SearchVehicle(int vehicleId)
- SearchVehicle(string vehicleName)
- SearchVehicle(decimal maximumRentalPrice)

### 3. Variation in Order of Parameters

Create overloaded methods named `DisplayBooking()`.

- DisplayBooking(int bookingId, string customerName)
- DisplayBooking(string customerName, int bookingId)

### Requirements

- Demonstrate static method overloading.
- Demonstrate non-static method overloading.
- Call all overloaded methods with appropriate arguments.
- Observe how the compiler selects the appropriate method.

## Method Overriding

Create a virtual method named `CalculateRental()` inside
the Vehicle class.

Override the method in the following subclasses:

### Car Class

- Calculate the base rental amount.
- Add Rs. 500 as a fixed insurance charge.

### Bike Class

- Calculate the base rental amount.
- Add Rs. 100 as a fixed helmet charge.

### Truck Class

- Calculate the base rental amount.
- Add Rs. 1000 as a fixed loading charge.

### Rental Calculation Example

| Vehicle | Daily Rent | Days | Extra Charge | Total |
|---------|------------|------|--------------|-------|
| Car | 1500 | 2 | 500 | 3500 |
| Bike | 500 | 2 | 100 | 1100 |
| Truck | 3000 | 2 | 1000 | 7000 |

Requirements:

- Use the virtual keyword in the Vehicle class.
- Use the override keyword in all subclasses.
- Override DisplayVehicleDetails() to display vehicle-specific data.
- Use the base keyword to reuse common method implementation.
- Store subclass objects in Vehicle reference variables.
- Demonstrate runtime polymorphism.

##  Type Casting

### 1. Implicit Type Casting

Demonstrate the following conversions:

- byte to int
- int to long
- int to double
- char to int

Display the original and converted values.

### 2. Explicit Type Casting

Demonstrate the following conversions:

- double to int
- decimal to int
- long to int
- int to char

Display the values before and after conversion.

Observe fractional truncation and possible data loss.

### 3. Upcasting

- Create Car, Bike, and Truck objects.
- Assign subclass objects to Vehicle reference variables.
- Invoke overridden methods using Vehicle references.
- Observe runtime polymorphism.

### 4. Downcasting

- Convert a Vehicle reference containing a Car object
  into a Car reference.
- Access Car-specific properties and methods.
- Perform the same operation for Bike and Truck objects.
- Use the `is` operator or pattern matching to verify
  the actual object type before downcasting.
- Prevent InvalidCastException during invalid conversions.

##  Vehicle-Specific Properties

### Car Class

- NumberOfSeats
- FuelType
- IsACAvailable

### Bike Class

- EngineCapacity
- HelmetAvailable
- Mileage

### Truck Class

- LoadingCapacity
- NumberOfWheels
- MaximumLoad

Initialize these properties using parameterized constructors.

Override DisplayVehicleDetails() to display both common
and vehicle-specific information.

##  Menu-Driven Application

Display the following menu repeatedly:

========================================
       VEHICLE RENTAL MANAGEMENT
========================================

1. Add Vehicle
2. Display All Vehicles
3. Display Available Vehicles
4. Register Customer
5. Search Vehicle
6. Book Vehicle
7. Return Vehicle
8. Calculate Rental Bill
9. Display Booking History
10. Display Company Statistics
11. Exit

Enter your choice:

### Booking Requirements

- Check whether the selected vehicle is available.
- Validate the rental duration.
- Calculate the rental amount using overridden methods.
- Apply additional charges, discount, and GST.
- Mark the vehicle as unavailable after successful booking.
- Update total bookings and total revenue.
- Display the booking confirmation.
- Make the vehicle available again after returning it.

## Sample Expected Output

========================================
           VEHICLE DETAILS
========================================

Vehicle ID          : 101
Vehicle Name        : Hyundai Creta
Vehicle Type        : Car
Registration Number : AP39AB1234
Rental Price/Day    : Rs. 1500
Number of Seats     : 5
Fuel Type           : Petrol
AC Available        : Yes
Availability        : Available

========================================
            RENTAL INVOICE
========================================

Booking ID          : 1001
Customer Name       : Ravi Kumar
Vehicle Name        : Hyundai Creta
Rental Days         : 3

Base Rental Amount  : Rs. 4500
Insurance Charge    : Rs. 500
Subtotal            : Rs. 5000
Discount (10%)      : Rs. 500
Taxable Amount      : Rs. 4500
GST (18%)           : Rs. 810
----------------------------------------
Final Rental Amount : Rs. 5310
----------------------------------------

Vehicle Booked Successfully!

## Mandatory Concepts Checklist

### Method Parameters

- [ ] out Parameter
- [ ] in Parameter
- [ ] Named Arguments
- [ ] params Parameter
- [ ] Optional Parameters

### Methods

- [ ] Static Methods
- [ ] Non-Static Methods
- [ ] Method Overloading
- [ ] Method Overriding
- [ ] virtual Keyword
- [ ] override Keyword

### Type Casting

- [ ] Implicit Type Casting
- [ ] Explicit Type Casting
- [ ] Upcasting
- [ ] Downcasting

### Constructors

- [ ] Parameterless Constructor
- [ ] Parameterized Constructor
- [ ] Copy Constructor
- [ ] Static Constructor
- [ ] Private Constructor
- [ ] Constructor Overloading
- [ ] Constructor Chaining
- [ ] this Keyword
- [ ] base Keyword

### OOP Concepts

- [ ] Classes and Objects
- [ ] Instance Fields
- [ ] Static Fields
- [ ] Constant Fields
- [ ] Readonly Fields
- [ ] Read-Write Properties
- [ ] Read-Only Properties
- [ ] Write-Only Properties
- [ ] Auto-Implemented Properties
- [ ] Init-Only Properties
- [ ] Computed Properties
- [ ] Inheritance
- [ ] Compile-Time Polymorphism
- [ ] Runtime Polymorphism

## Instructions

- Use only the C# concepts covered in class.
- Develop a Console Application only.
- Do not use databases or external APIs.
- Use arrays or List to maintain application data.
- Use decimal data type for monetary calculations.
- Use TryParse() to handle invalid numeric inputs.
- Use sample customer information.
- Maintain separate files for each class.
- Avoid unnecessary code duplication.
- Demonstrate all mandatory concepts in the application.
