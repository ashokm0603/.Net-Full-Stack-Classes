# Angular – Reactive Forms and Custom Validators

**Date:** 21-12-2026

## Task: Online Job Application Portal

### Objective

Develop an Online Job Application Portal using Angular Reactive
Forms, built-in validators, custom validators, FormGroup,
FormControl, FormBuilder, FormArray, and Bootstrap CSS.

## Application Setup

1. Create an Angular application named `job-application-portal`.
2. Install and configure Bootstrap CSS.
3. Import ReactiveFormsModule into the required components.
4. Create TypeScript interfaces for application data.

## Component Requirements

### 1. Header Component

- Create a Bootstrap navigation bar.
- Display the application name.
- Provide Home, Apply Now, and Applications navigation links
  using RouterLink.

### 2. Home Component

**Route:** `/home`

- Display a welcome message.
- Display information about the job application portal.
- Provide an "Apply Now" button.
- Navigate to `/apply` when the button is clicked.

### 3. Job Application Form Component

**Route:** `/apply`

Create a job application form using Reactive Forms.

#### Section A: Personal Information

| Field | Validation |
|-------|------------|
| Full Name | Required, minimum 3 characters |
| Email | Required, valid email format |
| Phone Number | Required, exactly 10 digits |
| Date of Birth | Required, minimum age 18 years |
| Gender | Required, radio button selection |
| Address | Required, minimum 10 characters |
| City | Required |
| PIN Code | Required, exactly 6 digits |

#### Section B: Educational Information

| Field | Validation |
|-------|------------|
| Qualification | Required, dropdown selection |
| Specialization | Required |
| College Name | Required |
| Graduation Year | Required, cannot be a future year |
| Percentage | Required, between 0 and 100 |

Qualification Options:

- B.Tech
- B.E
- B.Sc
- BCA
- MCA
- M.Tech
- MBA

#### Section C: Professional Information

| Field | Validation |
|-------|------------|
| Job Role | Required, dropdown selection |
| Experience Type | Required, Fresher or Experienced |
| Years of Experience | Required for experienced candidates |
| Previous Company | Required for experienced candidates |
| Expected Salary | Required, minimum Rs. 15000 |
| Preferred Location | Required |
| Notice Period | Required for experienced candidates |

Job Role Options:

- Frontend Developer
- Backend Developer
- Full Stack Developer
- Software Tester
- Data Analyst
- UI/UX Designer

#### Section D: Account Information

| Field | Validation |
|-------|------------|
| Username | Required, minimum 5 characters |
| Password | Required, minimum 6 characters |
| Confirm Password | Required, must match password |
| Terms and Conditions | Required, checkbox |

## Task 1: Reactive Forms

Implement the following Reactive Forms concepts:

- FormControl
- FormGroup
- FormBuilder
- FormArray
- Nested FormGroup
- Validators

Organize the form using nested FormGroups:

- personalInformation
- educationalInformation
- professionalInformation
- accountInformation

Use `formGroup`, `formGroupName`, `formControlName`,
and `formArrayName` in the HTML template.

## Task 2: Built-in Validators

Implement the following Angular built-in validators:

- Validators.required
- Validators.requiredTrue
- Validators.email
- Validators.minLength
- Validators.maxLength
- Validators.min
- Validators.max
- Validators.pattern

### Validation Requirements

- Display validation messages below each invalid field.
- Display messages when the field is touched or dirty.
- Apply Bootstrap `is-invalid` and `is-valid` classes.
- Disable the Submit button when the form is invalid.
- Display a success message after successful submission.

## Task 3: Custom Validators

Create a separate folder named `validators` and implement
the following reusable custom validators.

### 1. Name Validator

**Validator Name:** `nameValidator`

- Allow only alphabetic characters and spaces.
- Do not allow numbers or special characters.
- Do not allow a name containing only spaces.

Error Message:

"Name must contain only alphabetic characters and spaces."

### 2. Email Domain Validator

**Validator Name:** `emailDomainValidator`

- Accept the allowed email domains as parameters.
- Allow only the following email domains:
  - gmail.com
  - outlook.com
  - yahoo.com

Examples:

| Email | Result |
|-------|--------|
| applicant@gmail.com | Valid |
| applicant@outlook.com | Valid |
| applicant@example.com | Invalid |

Error Message:

"Please enter an email with an allowed domain."

### 3. Password Strength Validator

**Validator Name:** `passwordStrengthValidator`

The password must contain:

- Minimum 6 characters.
- At least one uppercase letter.
- At least one lowercase letter.
- At least one number.
- At least one special character.
- No whitespace.

Examples:

| Password | Result |
|----------|--------|
| Job@123 | Valid |
| job123 | Invalid |
| JOB@123 | Invalid |
| Job123 | Invalid |

Display individual error messages for each missing
password requirement.

### 4. Confirm Password Validator

**Validator Name:** `passwordMatchValidator`

- Compare Password and Confirm Password fields.
- Both passwords must be identical.
- Implement this as a FormGroup-level custom validator.

Error Message:

"Password and Confirm Password do not match."

### 5. Age Validator

**Validator Name:** `minimumAgeValidator`

- Accept the minimum age as a parameter.
- Calculate the applicant's age using the date of birth.
- Allow only applicants aged 18 years or above.
- Do not allow future dates.

Error Message:

"Applicant must be at least 18 years old."

### 6. Username Validator

**Validator Name:** `usernameValidator`

- Allow only letters, numbers, and underscores.
- Do not allow spaces.
- Username must start with an alphabetic character.

Examples:

| Username | Result |
|----------|--------|
| developer_01 | Valid |
| john123 | Valid |
| 123john | Invalid |
| john doe | Invalid |

## Task 4: Dynamic Forms Using FormArray

### Technical Skills

Create a dynamic FormArray named `skills`.

Each skill must contain:

- Skill Name
- Proficiency Level (Beginner, Intermediate, Advanced)

Requirements:

- Display at least one skill field by default.
- Provide an "Add Skill" button.
- Provide a "Remove Skill" button for each skill.
- Allow applicants to add a maximum of 10 skills.
- Apply required validation to each skill field.
- Prevent submission when any skill field is invalid.
- Do not allow duplicate skill names.

### Project Details

Create another FormArray named `projects`.

Each project must contain:

- Project Title
- Technologies Used
- Project Description
- GitHub Repository URL

Requirements:

- Allow applicants to add and remove projects dynamically.
- Project Title and Technologies Used are required.
- Project Description must contain at least 20 characters.
- GitHub URL is optional, but must be valid if entered.

## Task 5: Conditional Validation

Implement dynamic validations based on Experience Type.

### Fresher

- Hide Previous Company and Years of Experience fields.
- Remove their required validators.
- Hide the Notice Period field.

### Experienced

- Display Previous Company and Years of Experience fields.
- Make Previous Company mandatory.
- Years of Experience must be greater than zero.
- Display Notice Period and make it mandatory.

Use the following methods and properties:

- valueChanges
- setValidators()
- clearValidators()
- updateValueAndValidity()

## Task 6: Form Methods and Properties

Demonstrate the following Reactive Forms methods:

| Method | Requirement |
|--------|-------------|
| setValue() | Populate a complete sample application |
| patchValue() | Update selected personal information |
| reset() | Clear the application form |
| getRawValue() | Retrieve all form values, including disabled fields |
| push() | Add a new skill or project |
| removeAt() | Remove a skill or project |
| markAllAsTouched() | Display validation errors on invalid submission |

Use the following form properties:

- valid
- invalid
- touched
- untouched
- dirty
- pristine
- errors
- value

## Task 7: Application List Component

**Route:** `/applications`

- Display all submitted applications using Bootstrap cards
  or a Bootstrap table.
- Display the following information:
  - Applicant Name
  - Email
  - Qualification
  - Job Role
  - Experience
  - Technical Skills
  - Expected Salary
- Implement search based on applicant name.
- Filter applications based on job role.
- Provide View Details and Delete buttons.
- Display "No Applications Found" when the list is empty.
- Do not display passwords or confirm passwords.

## Task 8: Application Details Component

**Route:** `/applications/:id`

- Retrieve the application ID using ActivatedRoute.
- Display the selected applicant's information.
- Display technical skills and project details.
- Use appropriate built-in and custom pipes.
- Provide a Back to Applications button.

## Task 9: Application Service

Create a service named `ApplicationService`.

Implement the following methods:

- addApplication(application)
- getAllApplications()
- getApplicationById(id)
- deleteApplication(id)

Requirements:

- Use Dependency Injection to access the service.
- Maintain submitted applications inside the service.
- Assign a unique ID to every submitted application.
- Exclude password and confirm password from stored data.
- Reuse the service across the required components.

## Task 10: Bootstrap CSS

Design the application using:

- Navbar
- Container
- Responsive Grid System
- Form Controls
- Input Groups
- Radio Buttons
- Checkboxes
- Dropdowns
- Cards
- Tables
- Buttons
- Alerts
- Badges
- Validation Feedback

Make the application responsive across desktop and mobile devices.

## Expected Outcome

- Implementation of Angular Reactive Forms.
- Usage of FormControl, FormGroup, and FormBuilder.
- Nested FormGroups for organizing form data.
- Built-in and reusable custom validators.
- Parameterized custom validators.
- Cross-field validation using FormGroup.
- Dynamic form fields using FormArray.
- Conditional validation based on user input.
- Usage of Reactive Forms methods and properties.
- Component communication using Angular Services.
- Responsive user interface using Bootstrap CSS.

## Instructions

- Do not use Template-Driven Forms or ngModel.
- Use Reactive Forms for all form inputs.
- Do not use backend APIs or databases.
- This is a practice application, not a real authentication system.
- Maintain a separate folder for custom validators.
- Maintain proper folder structure and code readability.
- Test the form using both valid and invalid input values.
