# Angular – HTTP Client, Dependency Injection and Custom Pipes

**Date:** 18-12-2026

## Task: TV Series Explorer Application

### Objective

Develop a TV Series Explorer application using Angular HTTP Client,
Services, Dependency Injection, Custom Pipes, Routing, and Bootstrap CSS.

## API Endpoints

- All Shows: https://api.tvmaze.com/shows?page=0
- Show Details: https://api.tvmaze.com/shows/1
- Search Shows: https://api.tvmaze.com/search/shows?q=batman
- Show Episodes: https://api.tvmaze.com/shows/1/episodes

## Application Setup

1. Create an Angular application named `tv-series-explorer`.
2. Install and configure Bootstrap CSS.
3. Configure HttpClient using `provideHttpClient()`.
4. Create the required interfaces for API response data.

## Component Requirements

### 1. Header Component

- Create a Bootstrap navigation bar.
- Display the application name.
- Provide Home and TV Shows navigation links using RouterLink.

### 2. Home Component

**Route:** `/home`

- Display a welcome message.
- Display a brief introduction to the application.
- Provide an "Explore TV Shows" button.
- Navigate to the Shows Component when the button is clicked.

### 3. Shows Component

**Route:** `/shows`

- Inject ShowService using Dependency Injection.
- Fetch all TV shows using the GET API.
- Display shows using the reusable Show Card Component.
- Implement search functionality using the search API.
- Filter shows based on language, genre, rating, and status.
- Display a loading spinner while fetching data.
- Display appropriate error messages if the API request fails.
- Display "No Shows Found" when no results are available.

### 4. Show Card Component

Create a reusable component and receive show data using `@Input()`.

Display the following information:

- Show Image
- Show Name
- Language
- Genres
- Rating
- Runtime
- Status
- View Details Button

Use custom pipes to format rating, runtime, genres, and status.

When the user clicks View Details, navigate to `/shows/:id`
by passing the show ID.

### 5. Show Details Component

**Route:** `/shows/:id`

- Retrieve the show ID using ActivatedRoute.
- Inject ShowService using Dependency Injection.
- Fetch individual show details using the API.
- Display the following information:
  - Show Image
  - Show Name
  - Description
  - Language
  - Genres
  - Rating
  - Runtime
  - Premiered Date
  - Status
  - Official Website
- Apply appropriate built-in and custom pipes.
- Provide a "View Episodes" button.
- Navigate to `/shows/:id/episodes` when clicked.

### 6. Episodes Component

**Route:** `/shows/:id/episodes`

- Retrieve the show ID using ActivatedRoute.
- Inject ShowService using Dependency Injection.
- Fetch all episodes of the selected TV show.
- Display episodes using Bootstrap cards with:
  - Episode Image
  - Episode Name
  - Season Number
  - Episode Number
  - Runtime
  - Air Date
  - Description
- Filter episodes based on season number.
- Apply custom pipes to format runtime and description.
- Provide a Back to Show Details button.

### 7. Footer Component

- Display copyright information.
- Display API source information with a link to TVmaze.
- Make Header and Footer visible across all pages.
- Use RouterOutlet to display the respective page components.

## Services and Dependency Injection

Create an Angular service named `ShowService`.

Implement the following methods:

| Method | Description |
|--------|-------------|
| getAllShows() | Fetch all TV shows |
| getShowById(id) | Fetch individual show details |
| searchShows(name) | Search shows by name |
| getEpisodesByShowId(id) | Fetch episodes of a show |

### Requirements

- Register the service using `providedIn: 'root'`.
- Inject HttpClient into ShowService.
- Inject ShowService into the required components.
- Use constructor-based injection or the `inject()` function.
- Reuse the same service across multiple components.
- Maintain loose coupling between components and services.
- Do not write HTTP request logic directly inside components.

## Custom Pipes

### 1. Rating Status Pipe

**Pipe Name:** `ratingStatus`

| Rating | Output |
|--------|--------|
| 9 and above | Outstanding |
| 8 to below 9 | Excellent |
| 6 to below 8 | Good |
| Below 6 | Average |
| null | Not Rated |

### 2. Runtime Format Pipe

**Pipe Name:** `runtimeFormat`

Convert runtime from minutes into hours and minutes.

| Input | Output |
|-------|--------|
| 45 | 45 mins |
| 90 | 1 hr 30 mins |
| 120 | 2 hrs |
| 150 | 2 hrs 30 mins |

### 3. Genre Format Pipe

**Pipe Name:** `genreFormat`

Convert the genres array into a readable string.

Input: ["Action", "Drama", "Comedy"]

Output: Action | Drama | Comedy

### 4. Short Description Pipe

**Pipe Name:** `shortDescription`

- Remove HTML tags from the description.
- Accept the maximum character length as a parameter.
- Display a shortened description followed by "..." when required.

### 5. Show Status Pipe

**Pipe Name:** `showStatus`

| Input | Output |
|-------|--------|
| Running | Currently Airing |
| Ended | Series Completed |
| To Be Determined | Status Pending |
| In Development | Under Development |

## Bootstrap CSS Requirements

Use the following Bootstrap features:

- Navbar
- Container
- Responsive Grid System
- Cards
- Buttons
- Badges
- Dropdowns
- Search Input
- Loading Spinner
- Alerts

Make the application responsive across desktop and mobile devices.

## Expected Outcome

- Component interlinking and reusable components.
- Static and dynamic routing.
- Fetching data using Angular HTTP Client.
- Service creation and Dependency Injection.
- Loose coupling between components and services.
- Custom pipes with and without parameters.
- Searching and filtering API data.
- Responsive UI using Bootstrap CSS.

## Instructions

- Use the provided REST APIs instead of static data.
- API keys and registration are not required.
- Handle null values in the API response.
- Use custom pipes directly in HTML templates.
- Maintain proper folder structure and code readability.
- Complete the task individually.
