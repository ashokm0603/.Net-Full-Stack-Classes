<h3 align="right">Date:02-12-2026 </h3>

# HTML Fundamentals – Practice Tasks

## Task 1: Lists and Text Formatting

### Objective
Create a webpage that demonstrates different types of HTML lists along with basic text-formatting tags.

### Requirements

Create a new HTML page for Task 1.

1. Add a main heading for the webpage and display the heading at the center using HTML attributes/tags only. Do not use CSS.
2. Display examples of the following list types:
   - Ordered List (`<ol>`)
   - Unordered List (`<ul>`)
   - Description List (`<dl>`, `<dt>`, `<dd>`)
   - Nested List
3. Use meaningful real-world items in each list, such as programming languages, web technologies, courses, or daily activities.
4. Demonstrate text-formatting tags such as:
   - Bold / important text
   - Italic / emphasized text
   - Underlined text
   - Highlighted text
   - Other basic formatting tags covered in class
5. Use proper indentation and HTML structure.

### Expected Outcome
The page should clearly demonstrate all major HTML list types and basic text formatting in a single well-structured webpage.

---

## Task 2: HTML Table – Student Course / Product Information

### Objective
Create a real-world HTML table that demonstrates rows, columns, table headings, table body, table footer, row/column merging, column grouping, and images.

### Requirements

Create a new HTML page for Task 2.

Build a table for a realistic scenario such as a Student Course Enrollment or Product Catalog.

The table must include:

1. **Table heading**
   - Use `<thead>`
   - Include appropriate column headings.

2. **Table body**
   - Use `<tbody>`
   - Add multiple records/rows.

3. **Table footer**
   - Use `<tfoot>`
   - Display information such as total students, total products, total price, etc.

4. **Merge rows**
   - Use `rowspan` wherever appropriate.

5. **Merge columns**
   - Use `colspan` wherever appropriate.

6. **Group columns**
   - Use `<colgroup>` and `<col>` to demonstrate column grouping.

7. **Images inside table cells**
   - Include a few relevant images inside `<td>` cells.
   - Example: course/product images.

8. Use meaningful table data instead of random values.

### Example Scenario
Create a College Course Information Table containing:
- Course image
- Course name
- Course code
- Faculty
- Duration
- Mode
- Fees
- Total enrolled students

Use `rowspan` and `colspan` to create a properly structured table.

### Expected Outcome
The webpage should demonstrate how HTML tables can be used to represent structured real-world data, including merged rows, merged columns, grouped columns, and images.

---

## Task 3: HTML Registration Form

### Objective
Create a complete Student Registration Form using HTML form and input elements.

### Requirements

Create a new HTML page for Task 3.

Build a realistic Student Registration Form.

The form must demonstrate different HTML input types and form controls.

### Include the following:

#### 1. Text Inputs
- Full Name
- Username
- Phone Number
- Address

#### 2. Password
- Password
- Confirm Password

#### 3. Email
- Email Address

#### 4. Date
- Date of Birth

#### 5. Radio Buttons
For example:

**Gender**
- Male
- Female
- Other

#### 6. Checkboxes
For example:

**Technical Skills**
- HTML
- CSS
- JavaScript
- Java
- Python
- C#

#### 7. Select / Dropdown
Create dropdowns such as:
- Select State
- Select Course
- Select Qualification

#### 8. Other appropriate form elements
Include form elements covered in class, such as:
- `<textarea>`
- `<button>`
- `<label>`
- `<fieldset>`
- `<legend>`

Use appropriate attributes such as:
- `name`
- `value`
- `placeholder`
- `required`

### Important Constraint
**Do not use CSS for Task 3.**

The focus is only on practicing HTML form elements and input types.

The form heading should be clearly displayed and centered using HTML-based formatting, without CSS.

### Expected Outcome
The page should contain a complete, properly structured registration form demonstrating the major HTML input types and form controls covered in class.

---

## Task 4: Multimedia & Embedded Content Webpage

### Objective
Create a single multimedia webpage demonstrating HTML images, audio, video, YouTube videos, and Google Maps.

### Requirements

Create a new HTML page for Task 4.

Design the page as a Multimedia Gallery / Entertainment Page with multiple sections.

### Section 1: Image & Audio Section

Create a section containing multiple songs.

For each song:
- Display the song-related image.
- Display the song title.
- Add an HTML `<audio>` element.
- Enable audio controls so the user can play/pause the audio.

The structure should be similar to a simple music application:

```text
Song Image
Song Title
[ Audio Controls ]
```

You can use the concept of applications such as Spotify as inspiration, but do not need to recreate Spotify's design.

### Section 2: Video Section

Create a separate section containing HTML videos.

For each video:
- Display a video using the `<video>` tag.
- Enable video controls.
- Provide appropriate video attributes such as `controls`.
- Include multiple videos if possible.

Example:

```text
Video Title
[ Video Player ]
```

### Section 3: YouTube Videos

Create another section for YouTube videos.

Requirements:
1. Embed multiple YouTube videos.
2. Use the HTML `<iframe>` tag.
3. Display the videos directly on the webpage.
4. Give each video an appropriate title.

Example:

```text
YouTube Video 1
[ Embedded YouTube Video ]

YouTube Video 2
[ Embedded YouTube Video ]
```

### Section 4: Google Maps

Create a separate Google Maps section.

Requirements:
1. Embed a Google Map using an `<iframe>`.
2. Display a meaningful location such as:
   - College
   - Training center
   - City
   - Tourist location
3. Add an appropriate heading for the map section.

Example:

```text
Our Location
[ Embedded Google Map ]
```

### Overall Page Structure

```text
Multimedia Webpage
        │
        ├── Image & Audio Section
        │       ├── Song Image
        │       ├── Song Title
        │       └── Audio Controls
        │
        ├── Video Section
        │       └── HTML Video Player
        │
        ├── YouTube Section
        │       └── Embedded YouTube Videos
        │
        └── Google Maps Section
                └── Embedded Google Map
```

### Expected Outcome
Create one complete HTML webpage that demonstrates how different types of multimedia and external content can be embedded using HTML.

---

## Submission Guidelines

- Create 4 separate HTML pages, one for each task.
- Use HTML only for these tasks.
- Do not use CSS, since CSS has not been covered yet.
- Use proper indentation and meaningful names for HTML files.

Suggested structure:

```text
HTML-Tasks/
│
├── task-1-lists.html
├── task-2-table.html
├── task-3-registration-form.html
└── task-4-multimedia.html
```

### GitHub Submission

Push all four HTML files to a GitHub repository.

Your repository should contain:

```text
Task 1 → Lists & Text Formatting
Task 2 → Tables
Task 3 → Registration Form
Task 4 → Multimedia & Embedded Content
```

**Focus:** Write clean, properly structured HTML and make sure every requirement is demonstrated in the corresponding task.




<h3 align="right">Date: 03-12-2026</h3>

# CSS Fundamentals – Practice Tasks

## Task 2: CSS Text Properties & Color Values

### Objective
Create a simple **Student Profile webpage** and apply CSS text properties and different color values.

### Requirements

Create a new HTML page and demonstrate:

1. `color`
2. `background-color`
3. `font-family`
4. `font-size`
5. `font-weight`
6. `font-style`
7. `text-align`
8. `text-decoration`
9. `text-transform`
10. `letter-spacing`
11. `word-spacing`
12. `text-shadow`

### Color Values

Use different elements to demonstrate:

- Color Name
- HEX
- RGB
- RGBA
- HSL
- HSLA

### Content

Include:

- Student Name
- About Student
- Technical Skills
- Courses
- Contact Information

---

# Task 2: CSS Selectors

### Objective
Create a simple **Course Information webpage** and demonstrate different CSS selectors.

### Requirements

Demonstrate the following selectors:

1. Universal Selector `*`
2. Element Selector `p`
3. ID Selector `#id`
4. Class Selector `.class`
5. Grouping Selector `h1, p`
6. Descendant Selector `div p`
7. Child Selector `div > p`
8. Adjacent Sibling Selector `h2 + p`
9. General Sibling Selector `h2 ~ p`
10. Attribute Selector `input[type="text"]`
11. Pseudo-class selectors:
   - `:hover`
   - `:focus`
   - `:first-child`
   - `:last-child`
   - `:nth-child()`
12. Pseudo-elements:
   - `::first-letter`
   - `::first-line`
   - `::before`
   - `::after`

### Content

Include:

- Course heading
- Course descriptions
- Course list
- Student details
- Registration inputs
- Buttons
- Links

### Submission

```text
CSS-Tasks/
│
├── task-1-text-properties-colors.html
└── task-2-css-selectors.html
```

**Focus:** Practice CSS **text properties, color values, and all major CSS selectors** using simple HTML + CSS.