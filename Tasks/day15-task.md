# Angular – Data Binding, Template-Driven Forms and Component Communication

**Date:** 19-12-2026

## Task: Hospital Appointment Booking Application

### Objective

Develop a Hospital Appointment Booking application to demonstrate
data binding, template-driven forms, form validations, and data
communication between parent and child components.

## Application Setup

1. Create an Angular application named `hospital-appointment`.
2. Install and configure Bootstrap CSS.
3. Import FormsModule into the required components.
4. Create the following components:
   - Header Component
   - Home Component
   - Appointments Component
   - Appointment Form Component
   - Appointment List Component
   - Appointment Card Component
   - Appointment Summary Component
   - Footer Component

## Component Requirements

### 1. Header Component

- Create a Bootstrap navigation bar.
- Display the hospital name using interpolation.
- Provide Home and Appointments navigation links using RouterLink.

### 2. Home Component

**Route:** `/home`

- Display hospital information using interpolation.
- Display a hospital image using property binding.
- Provide a "Book Appointment" button.
- Navigate to `/appointments` when the button is clicked.

### 3. Appointments Component (Parent Component)

**Route:** `/appointments`

- Integrate the following child components:
  - Appointment Form Component
  - Appointment List Component
  - Appointment Summary Component
- Maintain the appointment data in an array.
- Receive newly booked appointments from the form component.
- Pass appointment data to the list and summary components.
- Implement appointment cancellation functionality.
- Update the appointment summary whenever data changes.

### 4. Appointment Form Component (Child Component)

Create an appointment booking form using Template-Driven Forms.

Include the following fields and validations:

| Field | Validation |
|-------|------------|
| Patient Name | Required, minimum 3 characters |
| Email | Required, valid email format |
| Phone Number | Required, exactly 10 digits |
| Age | Required, between 1 and 120 |
| Gender | Required, radio button selection |
| Department | Required, dropdown selection |
| Doctor Name | Required, dropdown selection |
| Appointment Date | Required, no past dates |
| Appointment Time | Required |
| Reason for Visit | Required, minimum 10 characters |
| Terms and Conditions | Required, checkbox |

Departments:

- General Medicine
- Cardiology
- Dermatology
- Orthopedics
- Neurology

#### Form Requirements

- Use `ngForm` and `ngModel`.
- Use two-way data binding with `[(ngModel)]`.
- Use template reference variables for form validation.
- Display validation messages below each invalid field.
- Display validation messages after the field is touched.
- Disable the Submit button when the form is invalid.
- Provide Submit and Reset buttons.
- Display a live preview of the patient name using interpolation.
- Update the doctor dropdown based on the selected department.
- Send valid appointment data to the parent component using
  `@Output()` and `EventEmitter`.
- Reset the form after successful submission.

### 5. Appointment List Component (Child Component)

- Receive the appointments array from the parent using `@Input()`.
- Display all appointments using the reusable Appointment Card
  Component.
- Provide a search input using two-way data binding.
- Search appointments based on patient name.
- Filter appointments based on department.
- Display "No Appointments Found" when the list is empty.
- Receive cancellation events from Appointment Card Component.
- Forward cancellation events to the parent using `@Output()`
  and `EventEmitter`.

### 6. Appointment Card Component (Reusable Child Component)

Receive individual appointment data using `@Input()`.

Display the following information:

- Appointment ID
- Patient Name
- Age and Gender
- Doctor Name
- Department
- Appointment Date
- Appointment Time
- Appointment Status

#### Requirements

- Use interpolation to display appointment information.
- Use property binding to disable the Cancel button when
  the appointment is already cancelled.
- Use event binding to handle button clicks.
- Use ngClass to apply Bootstrap badge colors:
  - Confirmed: Green
  - Cancelled: Red
- Emit the appointment ID using `@Output()` and `EventEmitter`
  when the Cancel button is clicked.

### 7. Appointment Summary Component (Child Component)

- Receive appointment data from the parent using `@Input()`.
- Display the following information using Bootstrap cards:
  - Total Appointments
  - Confirmed Appointments
  - Cancelled Appointments
- Automatically update the summary whenever an appointment
  is booked or cancelled.

### 8. Footer Component

- Display hospital contact information.
- Display copyright information.
- Keep Header and Footer visible across all pages.
- Use RouterOutlet to display the respective page components.

## Data Binding Requirements

Implement all four types of Angular data binding:

| Binding Type | Implementation |
|--------------|----------------|
| Interpolation | Display hospital and appointment information |
| Property Binding | Disable buttons and bind image URLs |
| Event Binding | Handle booking, cancellation and reset events |
| Two-Way Binding | Handle form inputs and search fields |

## Component Communication Requirements

### Parent to Child Communication – @Input()

- Pass appointment data from Appointments Component to
  Appointment List Component.
- Pass individual appointment data from Appointment List
  Component to Appointment Card Component.
- Pass appointment data to Appointment Summary Component.

### Child to Parent Communication – @Output() and EventEmitter

- Send newly booked appointment data from Appointment Form
  Component to Appointments Component.
- Send cancellation events from Appointment Card Component
  to Appointment List Component.
- Forward cancellation events from Appointment List Component
  to Appointments Component.

### Access Child Component – @ViewChild

- Create a public method named `resetAppointmentForm()` inside
  Appointment Form Component.
- Access Appointment Form Component from Appointments Component
  using `@ViewChild`.
- Create a "Clear Appointment Form" button in the parent component.
- When the button is clicked, call the child component's
  `resetAppointmentForm()` method.
- Create another method named `focusPatientName()` inside
  the form component.
- Provide a button in the parent component to call this method
  and focus the patient name input field.

## Bootstrap CSS Requirements

Use the following Bootstrap features:

- Navbar
- Container
- Responsive Grid System
- Form Controls
- Cards
- Buttons
- Badges
- Alerts
- Dropdowns
- Radio Buttons
- Checkboxes

Make the application responsive across desktop and mobile devices.

## Expected Outcome

- Implementation of all four types of data binding.
- Template-driven forms with proper validations.
- Parent-to-child communication using @Input().
- Child-to-parent communication using @Output() and EventEmitter.
- Accessing child component methods using @ViewChild.
- Reusable components and component interlinking.
- Dynamic appointment booking and cancellation.
- Responsive user interface using Bootstrap CSS.

## Instructions

- Use static doctor and department data.
- Backend APIs and databases are not required.
- Store appointment information in an array.
- Use TypeScript interfaces for appointment data.
- Do not use Reactive Forms for this task.
- Maintain proper folder structure and code readability.
