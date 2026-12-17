# Angular – Directives, Pipes and Bootstrap CSS

**Date:** 17-12-2026

## Task: Movie Ticket Booking Application

### Objective

Develop a movie ticket booking application using Angular
structural directives, attribute directives, custom directives,
built-in pipes, custom pipes, and Bootstrap CSS.

### Application Requirements

1. Create an Angular application named `movie-booking-app`.

2. Install and configure Bootstrap CSS.

3. Create the following components:
   - Header Component
   - Movies Component
   - Movie Card Component
   - Footer Component

4. Create at least 8 movies with the following information:
   - Movie ID
   - Movie Name
   - Movie Poster
   - Language
   - Genre
   - Description
   - Release Date
   - Duration
   - Ticket Price
   - Discount Percentage
   - Rating
   - Available Seats
   - Status (Now Showing, Coming Soon, Housefull)

5. Display all movies using reusable Bootstrap cards.

## Structural Directives

### *ngFor

- Display all movies dynamically using movie cards.
- Display available languages in a dropdown.
- Display available show timings.

### *ngIf

- Display the "Book Now" button only when seats are available
  and the movie is currently showing.
- Display "Sold Out" when available seats are zero.
- Display "Advance Booking Not Started" for upcoming movies.
- Display "No Movies Found" when the movie list is empty.

### ngSwitch

Display different messages based on movie status:

- Now Showing: Book Your Tickets
- Coming Soon: Releasing Soon
- Housefull: Tickets Unavailable

## Attribute Directives

### ngClass

Apply Bootstrap badge classes based on movie status:

- Now Showing: `bg-success`
- Coming Soon: `bg-warning`
- Housefull: `bg-danger`

### ngStyle

- Display ratings in green when the rating is 8 or above.
- Display ratings in orange when the rating is between 5 and 8.
- Display ratings in red when the rating is below 5.
- Change the ticket price color based on the discount.

## Task 3: Custom Directives

### Movie Highlight Directive

Create a custom directive named `appMovieHighlight`.

- Change the movie card background color when the mouse enters.
- Restore the original background color when the mouse leaves.

### Trending Movie Directive

Create a custom directive named `appTrendingMovie`.

- Accept the movie rating as an input.
- Apply a highlighted border to movies having a rating
  of 8.5 or above.

## Task 4: Built-in Pipes

Implement the following Angular pipes:

| Pipe | Requirement |
|------|-------------|
| uppercase | Display movie names in uppercase |
| lowercase | Display languages in lowercase |
| titlecase | Display movie genres in title case |
| currency | Display ticket prices in INR |
| date | Display release date in dd-MM-yyyy format |
| number | Display ratings with one decimal place |
| percent | Display discount percentage |
| slice | Display the first 100 characters of the description |
| json | Display selected movie information for debugging |
<!-- 
## Custom Pipes

### Discount Pipe

Create a custom pipe named `discount` to calculate the final
ticket price after applying the discount.

Example:

- Ticket Price: Rs. 300
- Discount: 20%
- Final Ticket Price: Rs. 240

### Duration Pipe

Create a custom pipe named `movieDuration` to convert
movie duration from minutes into hours and minutes.

Example:

- Input: 165 minutes
- Output: 2 hrs 45 mins -->

## Movie Filtering and Booking

- Filter movies based on the selected language.
- Filter movies based on their status.
- When the user clicks "Book Now", decrease the available
  seats by one.
- Update the movie status to Housefull when all seats
  are booked.

## Bootstrap CSS

Design the application using the following Bootstrap features:

- Navbar
- Container
- Responsive Grid System
- Cards
- Buttons
- Badges
- Alerts
- Dropdown
- Progress Bar to display seat availability

Make the application responsive across desktop and mobile devices.

### Expected Outcome

- Dynamic movie listing.
- Conditional rendering using structural directives.
- Dynamic styling using attribute directives.
- Reusable custom directives.
- Data formatting using built-in and custom pipes.
- Basic ticket booking and movie filtering.
- Responsive user interface using Bootstrap CSS.

### Instructions

- Use static movie data.
- Backend APIs and databases are not required.
- Payment gateway integration is not required.
- Use an Angular version that supports the structural
  directives covered in class.
- Maintain proper folder structure and code readability.
