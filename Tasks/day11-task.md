# Angular – Routing and Reusable Components

**Date:** 15-12-2026

## Task: Student Management Application

### Objective
Create an Angular application to demonstrate component interlinking,
reusable components, and different types of routing.

### Requirements

1. Create an Angular application named `student-management`.

2. Create the following components:
   - Header Component
   - Home Component
   - About Component
   - Students Component
   - Student Card Component
   - Student Details Component
   - Footer Component

3. Implement component interlinking by integrating the required
   components.

4. Create a reusable Student Card component to display:
   - Student Profile Image
   - Student Name
   - Roll Number
   - Department
   - View Details Button

5. Display at least 6 students from different departments using
   the reusable Student Card component.

6. Implement navigation using `RouterLink` and `RouterOutlet`.

7. Implement the following types of routing:

   ### Static Routes

   - `/home` – Display a welcome message.
   - `/about` – Display information about the institution.
   - `/students` – Display all student cards.

   ### Dynamic Routes

   - `/students/101`
   - `/students/102`

   When the user clicks the View Details button, navigate to
   the Student Details page.

   Retrieve the student ID using `ActivatedRoute` and display
   the corresponding student information.

   ### Query Parameter Routes

   - `/students?department=CSE`
   - `/students?department=ECE`
   - `/students?department=IT`

   Retrieve the department using `ActivatedRoute` and display
   only the students belonging to the selected department.

8. Make sure the Header and Footer components are visible
   on all pages.

9. Apply simple CSS styling to the application.

### Expected Outcome

- Component interlinking and reusability.
- Navigation between pages without page reload.
- Student details using dynamic routing.
- Department-wise filtering using query parameter routing.
- Proper usage of RouterLink, RouterOutlet, and ActivatedRoute.

### Note

- Use static student data.
- Backend APIs and databases are not required.
- Complete the task individually.
- Maintain proper folder structure and code readability.
