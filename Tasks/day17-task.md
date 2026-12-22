# C# – Fundamentals, Control Flow Statements and Methods

**Date:** 22-12-2026

## Task: Banking Management Console Application

### Objective

Develop a console-based Banking Management Application using C#
input/output methods, data types, variables, conditional statements,
looping statements, jumping statements, and methods with parameters.

## Application Setup

1. Create a C# Console Application named `BankingManagement`.
2. Use the .NET SDK and C# programming language.
3. Implement all functionalities using console input and output.
4. Maintain proper naming conventions and code readability.

## Data Types and Variables

Create a class named `BankAccount`.

Declare the following instance variables:

| Variable | Data Type |
|----------|-----------|
| accountNumber | long |
| accountHolderName | string |
| balance | decimal |
| accountType | string |
| age | int |
| gender | char |
| isActive | bool |

Declare the following static variables:

- bankName
- totalAccounts
- totalTransactions

Declare the following constant and readonly fields:

- `MINIMUM_BALANCE` – Constant value of Rs. 500.
- `MAXIMUM_WITHDRAWAL` – Constant value of Rs. 25000.
- `accountCreatedDate` – Readonly field initialized with the current date.

### Requirements

- Create at least two BankAccount objects.
- Demonstrate separate copies of instance variables.
- Demonstrate shared copies of static variables.
- Use local variables inside methods.
- Display account information using console output methods.

##  Console Input and Output Methods

Use the following Console methods:

| Method | Requirement |
|--------|-------------|
| Console.Write() | Display input prompts |
| Console.WriteLine() | Display account information |
| Console.ReadLine() | Read user input |
| Console.Read() | Read a character and display its integer value |
| Console.ReadKey() | Pause the application |
| Console.Clear() | Clear the console screen |

Read account holder information from the user.

Convert the input values into appropriate data types.

## Banking Menu

Display the following menu repeatedly:

====================================
       BANKING MANAGEMENT SYSTEM
====================================

1. Create Bank Account
2. Deposit Amount
3. Withdraw Amount
4. Check Balance
5. Display Account Details
6. Display Transaction History
7. Calculate Interest
8. Transfer Amount
9. Display Bank Statistics
10. Exit

Enter your choice:

Use a switch statement to execute the selected operation.

Display an appropriate error message when the user enters
an invalid menu option.

## Decision-Making Statements

### 1. if Statement

- Check whether the account is active.
- Display a warning message if the account is inactive.

### 2. if-else Statement

- Check whether the deposit amount is greater than zero.
- Deposit the amount if it is valid.
- Otherwise, display an error message.

### 3. else-if Statement

Categorize customers based on their account balance.

| Balance | Customer Category |
|---------|-------------------|
| Rs. 100000 and above | Platinum |
| Rs. 50000 to below Rs. 100000 | Gold |
| Rs. 10000 to below Rs. 50000 | Silver |
| Below Rs. 10000 | Regular |

### 4. Nested if-else Statement

Implement withdrawal validation:

- Check whether the account is active.
- Check whether the withdrawal amount is greater than zero.
- Check whether the amount is within the withdrawal limit.
- Check whether sufficient balance is available.
- Ensure that the remaining balance is at least Rs. 500.
- Withdraw the amount only when all conditions are satisfied.

### 5. switch Statement

Use a switch statement to select the account type.

1. Savings Account
2. Current Account
3. Salary Account

### 6. switch Expression

Calculate the annual interest rate based on the account type.

| Account Type | Interest Rate |
|--------------|---------------|
| Savings | 4% |
| Current | 0% |
| Salary | 3.5% |
| Other | 0% |

Use a switch expression to return the interest rate.

Note: These are sample interest rates for practice purposes.

## Looping Statements

### 1. for Loop

- Display the projected account balance for the next 5 years.
- Calculate the balance by applying annual compound interest.

### 2. while Loop

- Allow the user to enter the correct account PIN.
- Allow a maximum of 3 attempts.
- Display "Account Temporarily Locked" after 3 failed attempts.

### 3. do-while Loop

- Display the banking menu at least once.
- Continue displaying the menu until the user selects Exit.

### 4. foreach Loop

- Store transaction details in an array or List.
- Display all transaction details using a foreach loop.

## Jumping Statements

### break

- Exit the banking menu when the user selects Exit.
- Stop PIN verification after successful authentication.

### continue

- Skip invalid transaction amounts while processing
  multiple deposit amounts.
- Continue processing the remaining valid amounts.

## Methods

Create separate methods for each banking operation.

### Instance Methods

| Method Name | Responsibility |
|-------------|----------------|
| CreateAccount() | Read and initialize account information |
| Deposit(amount) | Deposit money into the account |
| Withdraw(amount) | Withdraw money from the account |
| CheckBalance() | Return the current balance |
| DisplayAccountDetails() | Display account information |
| DisplayTransactions() | Display transaction history |
| CalculateInterest() | Calculate annual interest |
| GetCustomerCategory() | Return the customer category |

### Static Methods

| Method Name | Responsibility |
|-------------|----------------|
| DisplayBankName() | Display the bank name |
| DisplayBankStatistics() | Display total accounts and transactions |
| ValidateAccountNumber(number) | Validate the account number |
| DisplayMenu() | Display the banking menu |

### Requirements

- Demonstrate methods with parameters.
- Demonstrate methods without parameters.
- Demonstrate methods with return values.
- Demonstrate void methods.
- Demonstrate static and non-static methods.
- Access instance methods using objects.
- Access static methods using the class name.

## Method Parameters

### 1. Pass by Value

Create a method named `CalculateAnnualInterest()`.

- Accept balance and interest rate as parameters.
- Calculate and return the interest amount.
- Demonstrate that the original balance remains unchanged.

Example:

Balance: Rs. 10000
Interest Rate: 4%
Interest Amount: Rs. 400
Original Balance: Rs. 10000

### 2. ref Parameter

Create a method named `UpdateBalance()`.

- Accept a balance variable using the ref keyword.
- Accept a transaction amount as another parameter.
- Update the original balance inside the method.
- Display the balance before and after calling the method.

Example:

Original Balance: Rs. 5000
Deposit Amount: Rs. 2000
Updated Balance: Rs. 7000

### 3. out Parameter

Create a method named `CalculateLoanDetails()`.

Accept the following parameters:

- Loan Amount
- Annual Interest Rate
- Loan Duration in Years

Return the following calculated values using out parameters:

- Total Interest
- Total Repayment Amount
- Monthly Installment

Use the simple interest formula:

Interest = (Principal * Rate * Time) / 100

Total Repayment = Principal + Interest

Monthly Installment = Total Repayment / (Years * 12)

Example:

Loan Amount: Rs. 100000
Interest Rate: 10%
Duration: 2 Years

Total Interest: Rs. 20000
Total Repayment: Rs. 120000
Monthly Installment: Rs. 5000

## Transaction History

Maintain transaction information containing:

- Transaction ID
- Transaction Type (Deposit, Withdrawal, Transfer)
- Transaction Amount
- Transaction Date and Time
- Remaining Balance

Display all successful transactions.

Do not add failed transactions to the transaction history.

Update the total transaction count after each successful
banking operation.

## Fund Transfer

Implement a method named `TransferAmount()`.

- Accept the receiver's BankAccount object and transfer amount.
- Validate both bank accounts.
- Check the sender's available balance.
- Ensure the minimum balance is maintained.
- Deduct the amount from the sender's account.
- Add the amount to the receiver's account.
- Update the transaction history of both accounts.
- Display a success or failure message.

## Sample Expected Output

====================================
         BANK ACCOUNT DETAILS
====================================

Bank Name       : ABC Bank
Account Number  : 1234567890
Account Holder  : Rahul Kumar
Account Type    : Savings
Account Balance : Rs. 25000
Account Status  : Active
Customer Type   : Silver

====================================
          TRANSACTION DETAILS
====================================

Transaction Type : Deposit
Deposit Amount   : Rs. 5000
Previous Balance : Rs. 25000
Updated Balance  : Rs. 30000

Transaction Completed Successfully!

## Mandatory Concepts Checklist

- [ ] Console Input and Output Methods
- [ ] Value Types and Reference Types
- [ ] Local Variables
- [ ] Instance Variables
- [ ] Static Variables
- [ ] Constant and Readonly Fields
- [ ] if Statement
- [ ] if-else Statement
- [ ] else-if Statement
- [ ] Nested if-else Statement
- [ ] switch Statement
- [ ] switch Expression
- [ ] for Loop
- [ ] while Loop
- [ ] do-while Loop
- [ ] foreach Loop
- [ ] break Statement
- [ ] continue Statement
- [ ] Static Methods
- [ ] Non-Static Methods
- [ ] Methods with Parameters
- [ ] Methods with Return Values
- [ ] Pass by Value
- [ ] ref Parameter
- [ ] out Parameter

## Instructions

- Use only the C# concepts covered in class.
- Use Console Application only.
- Do not use databases or external APIs.
- Use arrays or List to maintain account and transaction data.
- Use decimal data type for monetary calculations.
- Handle invalid numeric input using TryParse().
- Do not hardcode account holder information.
- Use separate methods for each operation.
- Avoid unnecessary code duplication.
- Use sample account information, not real banking credentials.
