# C# – Inheritance, Interfaces, Modern Types and Exception Handling

**Date:** 24-12-2026

## Task Courier and Logistics Management System

### Objective

Develop a console-based Courier and Logistics Management System
using namespaces, inheritance, interfaces, early and late binding,
records, structs, tuples, dynamic types, exception handling,
and custom exceptions.

## Application Setup

1. Create a C# Console Application named `CourierManagementSystem`.
2. Create separate files for classes, interfaces, records,
   structs, and custom exceptions.
3. Implement all functionalities using console input and output.

##  Namespaces

Organize the application using the following namespaces:

| Namespace | Responsibility |
|-----------|----------------|
| CourierManagement.Models | Classes, records and structs |
| CourierManagement.Interfaces | Interface declarations |
| CourierManagement.Services | Business logic |
| CourierManagement.Exceptions | Custom exceptions |
| CourierManagement.Utilities | Helper methods |

### Expected Folder Structure

CourierManagementSystem/
    Models/
        Shipment.cs
        DomesticShipment.cs
        InternationalShipment.cs
        ExpressShipment.cs
        Customer.cs
        PackageDimensions.cs
        TrackingDetails.cs
    Interfaces/
        ITrackable.cs
        IInsurable.cs
        IDeliverable.cs
    Services/
        ShipmentService.cs
        DeliveryService.cs
    Exceptions/
        InvalidWeightException.cs
        ShipmentNotFoundException.cs
        InvalidDestinationException.cs
        DeliveryLimitExceededException.cs
    Utilities/
        InputHelper.cs
    Program.cs

Requirements:

- Declare appropriate namespaces in each file.
- Import namespaces using the `using` keyword.
- Access classes and interfaces from different namespaces.

##  Inheritance

Create a base class named `Shipment`.

### Shipment Class

Include the following properties:

- ShipmentId
- SenderName
- ReceiverName
- Source
- Destination
- Weight
- BookingDate
- DeliveryStatus

Include the following methods:

- DisplayShipmentDetails()
- CalculateDeliveryCharge()
- UpdateDeliveryStatus()

### Single-Level Inheritance

Create a class named `DomesticShipment` that inherits Shipment.

Additional properties:

- Distance
- State

### Multilevel Inheritance

Create a class named `ExpressShipment` that inherits
DomesticShipment.

Additional properties:

- PriorityLevel
- ExpectedDeliveryHours

### Hierarchical Inheritance

Create another class named `InternationalShipment`
that inherits Shipment.

Additional properties:

- DestinationCountry
- CustomsCharge
- InternationalShippingCharge

### Class Hierarchy

                   Shipment
                       |
          ---------------------------
          |                         |
    DomesticShipment       InternationalShipment
          |
    ExpressShipment

### Requirements

- Initialize common properties using the base class constructor.
- Use the `base` keyword to invoke parent class constructors.
- Use the `base` keyword to access parent class methods.
- Override CalculateDeliveryCharge() in derived classes.
- Override DisplayShipmentDetails() to display additional
  shipment information.

##  Interfaces

Create the following interfaces.

### ITrackable

Methods:

- TrackShipment()
- GetCurrentLocation()

### IInsurable

Methods:

- CalculateInsurance()
- DisplayInsuranceDetails()

### IDeliverable

Methods:

- DeliverShipment()
- UpdateDeliveryStatus()

### Multiple Interface Implementation

Implement the following interfaces in InternationalShipment:

- ITrackable
- IInsurable
- IDeliverable

### Hybrid Inheritance

Create ExpressShipment by inheriting DomesticShipment
and implementing ITrackable and IDeliverable.

Requirements:

- Implement all required interface methods.
- Access implementing objects using interface references.
- Demonstrate loose coupling using interfaces.
- Pass interface references as method parameters.

Note:

C# does not support multiple class inheritance.
Multiple interfaces can be implemented by a single class.

##  Early Binding and Late Binding

### Early Binding – Method Overloading

Create overloaded methods named `CalculateCharge()`
inside ShipmentService.

- CalculateCharge(double weight)
- CalculateCharge(double weight, double distance)
- CalculateCharge(double weight, double distance,
  decimal insuranceCharge)

Call all overloaded methods with appropriate arguments.

Observe how the compiler selects the method based on
the parameter list.

### Late Binding – Method Overriding

Declare CalculateDeliveryCharge() as a virtual method
inside the Shipment class.

Override the method in the following classes:

| Shipment Type | Delivery Charge |
|---------------|-----------------|
| Domestic | Rs. 50 per kg |
| International | Rs. 500 per kg + Customs Charge |
| Express | Domestic Charge + Rs. 200 |

Requirements:

- Create objects of all three shipment types.
- Store derived class objects in Shipment reference variables.
- Invoke CalculateDeliveryCharge() using base class references.
- Observe how the appropriate overridden method is selected
  during runtime.

##  Records

Create a positional record named `Customer`.

Include the following information:

- CustomerId
- CustomerName
- Email
- PhoneNumber
- Address

Create another record named `TrackingDetails`.

Include the following information:

- TrackingId
- CurrentLocation
- DeliveryStatus
- UpdatedDate

### Requirements

- Create two Customer records with identical values.
- Compare both records using the equality operator.
- Observe value-based equality.
- Display record information using ToString().
- Create a modified copy of a Customer record using
  the `with` expression.
- Update the address in the copied record.
- Verify that the original record remains unchanged.

### Expected Output

Customer 1: Ravi Kumar, Vijayawada
Customer 2: Ravi Kumar, Vijayawada

Record Equality: True

Original Address: Vijayawada
Updated Address: Hyderabad

##  Structs

Create a struct named `PackageDimensions`.

Include the following properties:

- Length
- Width
- Height

Create a parameterized constructor to initialize the dimensions.

Implement the following methods:

- CalculateVolume()
- CalculateVolumetricWeight()
- DisplayDimensions()

### Formulas

Volume = Length * Width * Height

Volumetric Weight = Volume / 5000

Assume dimensions are measured in centimeters and
volumetric weight is measured in kilograms.

### Requirements

- Create a PackageDimensions struct object.
- Assign it to another struct variable.
- Modify the dimensions of the copied variable.
- Display both original and copied values.
- Demonstrate value-type behavior.
- Implement an interface named IMeasurable in the struct.

### Example

Length : 50 cm
Width  : 40 cm
Height : 30 cm

Volume            : 60000 cm³
Volumetric Weight : 12 kg

##  Tuples

Create a method named `CalculateShipmentBill()`.

Accept the following parameters:

- Delivery Charge
- Insurance Charge
- Customs Charge

Return the following values using a named tuple:

- Subtotal
- GST Amount
- Final Amount

Use an illustrative GST rate of 18%.

### Example

Delivery Charge  : Rs. 1000
Insurance Charge : Rs. 200
Customs Charge   : Rs. 300

Subtotal         : Rs. 1500
GST Amount       : Rs. 270
Final Amount     : Rs. 1770

### Additional Requirement

Create another method named `GetShipmentStatistics()`.

Return the following values using a tuple:

- Total Shipments
- Delivered Shipments
- Pending Shipments
- Cancelled Shipments

Access tuple values using named elements and demonstrate
tuple deconstruction.

##  Dynamic Type

Create a method named `DisplayTrackingInformation()`
that accepts a dynamic parameter.

Pass the following types of values to the method:

- Integer tracking ID
- String tracking ID
- TrackingDetails record object
- Boolean delivery status

### Requirements

- Declare a variable using the dynamic keyword.
- Assign different types of values to the same variable.
- Display the value and its runtime type.
- Observe the difference between var and dynamic.
- Demonstrate a runtime binding error using an invalid
  member access and handle the exception.

##  Exception Handling

Implement exception handling throughout the application.

Use the following concepts:

- try
- catch
- Multiple catch blocks
- finally
- throw
- Exception filters using `when`

### Handle the Following Exceptions

| Exception | Scenario |
|-----------|----------|
| FormatException | Entering text instead of package weight |
| OverflowException | Entering a number beyond the datatype range |
| DivideByZeroException | Dividing an integer delivery charge by zero |
| NullReferenceException | Accessing an uninitialized shipment reference |
| IndexOutOfRangeException | Accessing an invalid shipment array index |
| FileNotFoundException | Reading a shipment report that does not exist |
| ArgumentException | Passing invalid arguments to a method |

### Requirements

- Display user-friendly error messages.
- Prevent unexpected application termination.
- Use separate catch blocks for specific exceptions.
- Use a finally block to display operation completion.
- Use exception filters to handle selected error conditions.
- Allow the user to retry after entering invalid input.
- Demonstrate the listed exceptions using controlled test cases.
- Prevent avoidable exceptions using proper input validation
  in the actual application.

## : Custom Exceptions

Create a separate namespace named `CourierManagement.Exceptions`.

Create the following custom exception classes by inheriting
the built-in Exception class.

### 1. InvalidWeightException

Throw this exception when:

- Package weight is zero.
- Package weight is negative.
- Package weight exceeds 50 kg.

Error Message:

"Package weight must be greater than 0 and not exceed 50 kg."

### 2. ShipmentNotFoundException

Throw this exception when:

- The user enters a shipment ID that does not exist.
- The user attempts to track an unavailable shipment.

Error Message:

"Shipment not found. Please enter a valid shipment ID."

### 3. InvalidDestinationException

Throw this exception when:

- Destination is empty.
- Source and destination are the same.

Error Message:

"Please provide a valid shipment destination."

### 4. DeliveryLimitExceededException

Throw this exception when:

- The number of booked shipments exceeds the daily
  booking limit of 20 shipments.

Error Message:

"Daily shipment booking limit exceeded."

### Requirements

- Inherit all custom exception classes from Exception.
- Create parameterized constructors accepting error messages.
- Pass error messages to the base Exception constructor.
- Throw custom exceptions using the `throw` keyword.
- Handle each custom exception using appropriate catch blocks.
- Verify the application using valid and invalid inputs.

## : Menu-Driven Application

Display the following menu repeatedly:

========================================
     COURIER AND LOGISTICS SYSTEM
========================================

1. Register Customer
2. Book Domestic Shipment
3. Book International Shipment
4. Book Express Shipment
5. Display All Shipments
6. Track Shipment
7. Calculate Delivery Charges
8. Calculate Package Dimensions
9. Update Delivery Status
10. Cancel Shipment
11. Display Shipment Statistics
12. Exit

Enter your choice:

### Booking Requirements

- Generate a unique shipment ID.
- Read sender and receiver information.
- Read package weight and dimensions.
- Validate shipment details.
- Calculate delivery charges using overridden methods.
- Calculate insurance charges when applicable.
- Generate the final bill using a tuple.
- Store tracking information using records.
- Handle invalid input using exception handling.
- Display booking confirmation after successful booking.

### Shipment Status

Maintain the following delivery statuses:

- Booked
- In Transit
- Out for Delivery
- Delivered
- Cancelled

## Sample Expected Output

========================================
          SHIPMENT BOOKING DETAILS
========================================

Shipment ID       : SH1001
Sender Name       : Ravi Kumar
Receiver Name     : Sai Kumar
Shipment Type     : Express
Source            : Vijayawada
Destination       : Hyderabad
Package Weight    : 10 kg
Delivery Status   : Booked

========================================
             SHIPMENT INVOICE
========================================

Base Delivery Charge : Rs. 500
Express Charge       : Rs. 200
Insurance Charge     : Rs. 100
Subtotal             : Rs. 800
GST (18%)            : Rs. 144
----------------------------------------
Final Amount         : Rs. 944
----------------------------------------

Shipment Booked Successfully!

### Invalid Input Example

Enter Package Weight: -10

Exception: InvalidWeightException

Message: Package weight must be greater than 0
and not exceed 50 kg.

Please enter a valid package weight.

## Mandatory Concepts Checklist

### Namespaces

- [ ] Namespace Declaration
- [ ] using Keyword
- [ ] Organizing Classes and Interfaces

### Inheritance and Interfaces

- [ ] Single-Level Inheritance
- [ ] Multilevel Inheritance
- [ ] Hierarchical Inheritance
- [ ] Multiple Interface Implementation
- [ ] Hybrid Inheritance using Interfaces
- [ ] base Keyword
- [ ] Interface Declaration
- [ ] Interface Implementation
- [ ] Interface References
- [ ] Loose Coupling

### Binding and Polymorphism

- [ ] Early Binding
- [ ] Late Binding
- [ ] Method Overloading
- [ ] Method Overriding
- [ ] virtual Keyword
- [ ] override Keyword

### Modern C# Types

- [ ] Records
- [ ] Value-Based Equality
- [ ] with Expression
- [ ] Structs
- [ ] Value-Type Behavior
- [ ] Tuples
- [ ] Named Tuples
- [ ] Tuple Deconstruction
- [ ] Dynamic Type

### Exception Handling

- [ ] try Block
- [ ] catch Block
- [ ] Multiple catch Blocks
- [ ] finally Block
- [ ] throw Keyword
- [ ] Exception Filters
- [ ] Built-in Exceptions
- [ ] Custom Exceptions

## Instructions

- Develop a C# Console Application only.
- Use the C# concepts covered in class.
- Do not use databases or external APIs.
- Use arrays to maintain customer and shipment information.
- Use decimal datatype for monetary calculations.
- Maintain separate files for classes, interfaces, records,
  structs, and custom exceptions.
- Use meaningful namespaces.
- Avoid unnecessary code duplication.
- Test the application with valid and invalid inputs.
- Use sample customer information.
