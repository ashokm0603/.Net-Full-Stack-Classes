# Angular – Protected Routes and Structural Directives

**Date:** 17-12-2026

## Task: Role-Based Employee Management Application

### Objective

Create an Angular application to implement authentication,
role-based protected routes, and structural directives.

### Requirements

1. Create an Angular application named `employee-management`.

2. Create the following components:
   - Header Component
   - Login Component
   - Admin Dashboard Component
   - Employee Dashboard Component
   - Employee List Component
   - Unauthorized Component
   - Footer Component

3. Create a Login page with the following fields:
   - Email
   - Password
   - Login Button

4. Implement authentication using the following static credentials:

   | Email | Password | Role |
   |-------|----------|------|
   | admin@gmail.com | Admin@123 | ADMIN |
   | employee@gmail.com | Employee@123 | EMPLOYEE |

5. Store the logged-in user information and role in localStorage
   after successful login.

6. Implement protected routes using Angular Route Guards.

   | Route | Access |
   |-------|--------|
   | `/login` | Public |
   | `/admin/dashboard` | Admin Only |
   | `/admin/employees` | Admin Only |
   | `/employee/dashboard` | Employee Only |
   | `/unauthorized` | Public |

7. Implement role-based navigation:
   - Redirect Admin to the Admin Dashboard after login.
   - Redirect Employee to the Employee Dashboard after login.
   - Redirect unauthenticated users to the Login page.
   - Redirect users without the required role to the Unauthorized page.

8. Implement the following role-based features:

   ### Admin Dashboard
   - Display a welcome message.
   - Display the total number of employees.
   - Display the employee list.
   - Display Add, Edit, and Delete buttons.

   ### Employee Dashboard
   - Display a welcome message.
   - Display employee profile information.
   - Display assigned tasks and their status.

9. Implement Angular structural directives:

   ### *ngIf
   - Display error messages for invalid login credentials.
   - Display Login or Logout buttons based on authentication.
   - Display navigation links based on the logged-in user's role.

   ### *ngFor
   - Display at least 5 employees in the Admin Dashboard.
   - Display assigned tasks in the Employee Dashboard.

   ### ngSwitch
   - Display task status based on the following values:
     - Pending
     - In Progress
     - Completed

10. Implement Logout functionality:
    - Clear the authentication information from localStorage.
    - Redirect the user to the Login page.
    - Prevent access to protected pages after logout.

11. Apply  Bootstrap styling.


### Expected Outcome

- Authentication and role-based navigation.
- Protected routes using Angular Route Guards.
- Conditional rendering using structural directives.
- Dynamic rendering of employee and task information.
- Login and Logout functionality.

### Note

- Use static data. Backend APIs are not required.
- Add, Edit, and Delete functionality is optional.
- Use the structural directives covered in class.
- Import CommonModule wherever required for legacy directives.
- Modern Angular applications can also use @if, @for, and @switch.
- LocalStorage-based authentication is for practice purposes only.
- Complete the task individually.
- Maintain proper folder structure and code readability.
