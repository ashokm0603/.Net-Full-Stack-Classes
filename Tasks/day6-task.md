# **JavaScript Fetch API – Practical Task**

**Task: Develop a User Management Dashboard using DummyJSON API**

### **Objective**

Create a dynamic User Management Dashboard by fetching user details from the DummyJSON API using JavaScript Fetch API. Display the retrieved data in a professional webpage using DOM manipulation.

**API URL:** [https://dummyjson.com/users](https://dummyjson.com/users?utm_source=chatgpt.com)

### **Requirements**

**1. Fetch API Data**

- Use JavaScript `fetch()` to retrieve user details.
- Use `async` and `await` to handle API requests.
- Convert the API response into JSON using `response.json()`.
- Retrieve the `users` array from the API response.
- Display all users dynamically on the webpage.

**2. User Details Display**

Display the following information for every user:

- User ID
- Profile Image
- First Name
- Last Name
- Age
- Gender
- Email
- Phone Number
- Address
- Company Name

Use cards or a table to display user information.

**3. DOM Manipulation**

- Create HTML elements dynamically using `document.createElement()`.
- Display API data using `innerHTML` or `textContent`.
- Display profile images dynamically.
- Append user cards to the main container.
- Clear existing content before displaying new results.

**4. Search Functionality**

- Add a search input field.
- Search users by first name.
- Search users by last name.
- Display matching users dynamically.
- Display an appropriate message when no users are found.

**5. Filter Functionality**

Add filters for:

- Gender (Male / Female)
- Age (Above 30 / Below 30)
- Company Department

**6. Sorting Functionality**

Implement sorting options:

- Sort users by First Name (A–Z).
- Sort users by First Name (Z–A).
- Sort users by Age (Ascending).
- Sort users by Age (Descending).

**7. Pagination**

- Display 10 users per page.
- Add Previous and Next buttons.
- Display the current page number.
- Update user cards whenever the page changes.

Use API pagination parameters:

```
https://dummyjson.com/users?limit=10&skip=0
```

**8. Error Handling**

- Display a loading message while fetching data.
- Handle API errors using `try...catch`.
- Handle unsuccessful HTTP responses.
- Display an error message if the API is unavailable.

### **Additional Instructions**

1. Use HTML, CSS and Vanilla JavaScript only.
2. Use external JavaScript (`script.js`).
3. Use external CSS (`style.css`).
4. Do not use React, Angular, Bootstrap or other frameworks.
5. Use `fetch()` for API integration.
6. Use DOM selectors and DOM manipulation.
7. Use `addEventListener()` for event handling.
8. Make the webpage responsive.
9. Maintain a professional dashboard UI.
10. Ensure search, filtering, sorting and pagination work correctly.

### **Any Expected UI Design**

[| Management platform | Web App | :: Behance](https://images.openai.com/static-rsc-4/KNlD9Tc66bijyTuVv9OWB-SzmpbfzTbNzjc2D_fQmI_fmUZXFQHqjgR9DuUb6DSwSPJmqsqN1XPXJ0W5wYKAF_r7VVG1f4VgvnwI1jYyn1GaFun2Vodr2FRYk3I-3OE-wI8FPW0V9IUwZSO5uFyV6cPcA1bza2NSC4nbq6c8stY?purpose=inline)

[Browse thousands of User Management Dashboard images for design inspiration | Dribbble](https://images.openai.com/static-rsc-4/P1rJCZsnyGz4ekeLMWNQvnn4BQJ7iQbl-wweBc3Ah8v79dykhAiWKOHLpfVbGMTg8U_G7pSh9h0z3tFIKShpBL-KoHjDrhvnjIFxlU8IpN2xvD8bHHOBe7VsYOKYdCouNoyLqiVCIiqwp5EZvZuxY-hh0fBVakwAZB-n0pxjOT8?purpose=inline)

[Constructor X For Figma Design System by Spline One on Dribbble](https://images.openai.com/static-rsc-4/icjY48osG1N4a1gJCGP5szt09rfb3DfuPjuJDG-Fg_P_EVi2jFw4mTsxTX2twFu4Jj9DAZDiInrdS0gH0feOnw26G17TES77MrMAOMrKdDz_oLPlOV06F0AWA9cN8ZZZMkTwNrD9SV4fVVqT-E5uOGSXsIlt6uIBgAY5VPwip-w?purpose=inline)


### **Bonus Tasks**

1. Add a View Details button for every user.
2. On clicking View Details, display complete user information in a modal.
3. Add a Refresh button to fetch the latest API data.
4. Add a total users count.
5. Add a gender-wise user count.
6. Add a department-wise user count.

### **Project Structure**

```
User-Management/
│
├── index.html
│
├── css/
│   └── style.css
│
└── js/
    └── script.js
```

### **Submission**

- Complete working User Management Dashboard.
- API integration using Fetch API.
- Search, filter and sorting functionality.
- Pagination implementation.
- Responsive UI.
- GitHub repository link.

**Task Completion:** Fetch users from DummyJSON API and dynamically display them on the webpage. Search, filter, sort, paginate and view individual user details without refreshing the browser.

**Reference:** [DummyJSON Users API](https://dummyjson.com/users?utm_source=chatgpt.com) — returns a `users` array along with pagination metadata.&#x20;
