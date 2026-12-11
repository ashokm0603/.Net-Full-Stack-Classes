# **TypeScript – Modules, Configuration & Decorators Practical Task**

### **Task: Develop an Employee Management Application Using TypeScript**

### **Objective**

Create an Employee Management Application using TypeScript. Implement modules, TypeScript project configuration (`tsconfig.json`), classes, types and decorators.

### **Requirements**

**1. TypeScript Project Setup**

- Create a new TypeScript project.
- Initialize the Node.js project using `npm init -y`.
- Install TypeScript.
- Generate `tsconfig.json` using `npx tsc --init`.
- Configure the following:
  - `rootDir`
  - `outDir`
  - `target`
  - `module`
  - `strict`
  - `experimentalDecorators`
- Compile the TypeScript application using `npx tsc`.
- Execute the generated JavaScript files using Node.js.

**2. Modules**

Create separate TypeScript modules for:

- `Employee.ts` – Employee class.
- `Department.ts` – Department class.
- `Manager.ts` – Manager class.
- `EmployeeService.ts` – Employee management operations.
- `main.ts` – Application entry point.

Implement:

- Named exports.
- Default exports.
- Named imports.
- Default imports.
- Importing multiple classes from different modules.

**3. TypeScript Types**

Demonstrate the following types:

- Primitive types (`string`, `number`, `boolean`).
- Arrays.
- Objects.
- Interfaces.
- Type aliases.
- Union types.
- Optional properties.
- Function parameter and return types.

**4. Class Decorator**

Create a class decorator named `LogClass`.

Requirements:

- Apply the decorator to the Employee class.
- Display a message when the class is decorated.
- Display the class name.

**5. Method Decorator**

Create a method decorator named `LogMethod`.

Requirements:

- Apply the decorator to methods such as `addEmployee()` and `updateSalary()`.
- Display the method name.
- Display a message when the method is executed.

**6. Property Decorator**

Create a property decorator named `Required`.

Requirements:

- Apply the decorator to employee properties such as:
  - Employee ID
  - Employee Name
  - Email
- Demonstrate property validation.
- Display appropriate validation messages.

### **Additional Instructions**

1. Use TypeScript only.
2. Create separate files for modules and decorators.
3. Use `import` and `export` properly.
4. Use TypeScript decorators with appropriate types.
5. Enable decorator support in `tsconfig.json`.
6. Use meaningful real-time employee management examples.
7. Compile and execute the application successfully.
8. Do not use external libraries or frameworks.

### **Expected Project Structure**

```
Employee-Management/
│
├── src/
│   ├── models/
│   │   ├── Employee.ts
│   │   ├── Department.ts
│   │   └── Manager.ts
│   │
│   ├── services/
│   │   └── EmployeeService.ts
│   │
│   ├── decorators/
│   │   ├── LogClass.ts
│   │   ├── LogMethod.ts
│   │   └── Required.ts
│   │
│   └── main.ts
│
├── dist/
├── package.json
└── tsconfig.json
```

### **Expected Output**

Your application should demonstrate:

- Successful TypeScript project configuration.
- Module creation and importing/exporting.
- Employee and department management.
- Class decorator execution.
- Method decorator execution.
- Property decorator validation.
- Successful TypeScript compilation.



**Task Completion:** Build a working Employee Management Application demonstrating TypeScript Modules, Types, Project Configuration and all three Decorator types: Class, Method and Property.