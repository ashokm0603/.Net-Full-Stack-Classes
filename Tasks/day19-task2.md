# C# – Custom Exceptions Based on HTTP Status Codes

**Date:** 24-12-2026

## Task HTTP Response and Custom Exception Handling System

### Objective

Develop a C# Console Application that simulates HTTP requests
and responses and implements custom exception handling based
on HTTP response status codes.

Handle the following HTTP response categories:

- 2xx – Successful Responses
- 3xx – Redirection Responses
- 4xx – Client-Side Errors
- 5xx – Server-Side Errors

## Application Setup

1. Create a C# Console Application named `HttpResponseHandler`.
2. Create separate namespaces for models, services, and exceptions.
3. Create individual classes for custom exceptions.
4. Simulate HTTP responses without using external APIs.

## : HTTP Status Codes

Implement the following HTTP status codes.

### Successful Responses (2xx)

| Status Code | Status Name |
|-------------|-------------|
| 200 | OK |
| 201 | Created |
| 202 | Accepted |
| 204 | No Content |

### Redirection Responses (3xx)

| Status Code | Status Name |
|-------------|-------------|
| 301 | Moved Permanently |
| 302 | Found |
| 303 | See Other |
| 304 | Not Modified |
| 307 | Temporary Redirect |
| 308 | Permanent Redirect |

### Client-Side Errors (4xx)

| Status Code | Status Name |
|-------------|-------------|
| 400 | Bad Request |
| 401 | Unauthorized |
| 403 | Forbidden |
| 404 | Not Found |
| 405 | Method Not Allowed |
| 408 | Request Timeout |
| 409 | Conflict |
| 422 | Unprocessable Content |
| 429 | Too Many Requests |

### Server-Side Errors (5xx)

| Status Code | Status Name |
|-------------|-------------|
| 500 | Internal Server Error |
| 501 | Not Implemented |
| 502 | Bad Gateway |
| 503 | Service Unavailable |
| 504 | Gateway Timeout |

## : Custom Exception Hierarchy

Create a base custom exception class named
`HttpResponseException` by inheriting the Exception class.

Create the following properties:

- StatusCode
- StatusName
- RequestUrl
- Timestamp

Create a parameterized constructor to initialize the properties
and pass the error message to the base Exception constructor.

### Exception Hierarchy

Exception
    |
    HttpResponseException
        |
        |-- RedirectionException
        |       |-- MovedPermanentlyException
        |       |-- TemporaryRedirectException
        |       |-- PermanentRedirectException
        |
        |-- ClientErrorException
        |       |-- BadRequestException
        |       |-- UnauthorizedException
        |       |-- ForbiddenException
        |       |-- NotFoundException
        |       |-- MethodNotAllowedException
        |       |-- RequestTimeoutException
        |       |-- ConflictException
        |       |-- UnprocessableContentException
        |       |-- TooManyRequestsException
        |
        |-- ServerErrorException
                |-- InternalServerErrorException
                |-- NotImplementedException
                |-- BadGatewayException
                |-- ServiceUnavailableException
                |-- GatewayTimeoutException

### Requirements

- Implement multilevel and hierarchical inheritance.
- Use the `base` keyword to invoke parent constructors.
- Use meaningful exception messages.
- Initialize the corresponding status code in each exception.
- Create separate files for custom exception classes.

## : Client-Side Custom Exceptions

Implement the following custom exceptions and scenarios.

| Exception | Code | Scenario |
|-----------|------|----------|
| BadRequestException | 400 | Invalid request data |
| UnauthorizedException | 401 | Missing or invalid authentication token |
| ForbiddenException | 403 | User does not have required permission |
| NotFoundException | 404 | Requested resource does not exist |
| MethodNotAllowedException | 405 | Unsupported HTTP request method |
| RequestTimeoutException | 408 | Request was not received within the allowed time |
| ConflictException | 409 | Resource already exists |
| UnprocessableContentException | 422 | Valid request format but invalid field values |
| TooManyRequestsException | 429 | Request limit exceeded |

### Example Scenarios

1. Login without an authentication token – 401.
2. Access an admin resource as a normal user – 403.
3. Search for a resource using an invalid ID – 404.
4. Register with an already existing email – 409.
5. Submit an invalid registration form – 422.
6. Exceed the maximum request limit – 429.

Throw and handle the corresponding custom exception
for each scenario.

## : Server-Side Custom Exceptions

Implement the following custom exceptions.

| Exception | Code | Scenario |
|-----------|------|----------|
| InternalServerErrorException | 500 | Unexpected server failure |
| NotImplementedException | 501 | Requested functionality is not supported by the server |
| BadGatewayException | 502 | Invalid response from an upstream server |
| ServiceUnavailableException | 503 | Server maintenance or temporary overload |
| GatewayTimeoutException | 504 | Upstream server response timeout |

Simulate server failures using boolean variables or
predefined test conditions.

### Example Scenarios

- Database operation unexpectedly fails – 500.
- Requested server functionality is not implemented – 501.
- Upstream service returns an invalid response – 502.
- Server is under maintenance – 503.
- Upstream server fails to respond within the time limit – 504.

Note: Actual database connections are not required.

## : Redirection Custom Exceptions

Create a class named `RedirectionException` that inherits
HttpResponseException.

Include an additional property:

- RedirectUrl

Implement the following custom exceptions:

| Exception | Code |
|-----------|------|
| MovedPermanentlyException | 301 |
| FoundRedirectException | 302 |
| SeeOtherException | 303 |
| TemporaryRedirectException | 307 |
| PermanentRedirectException | 308 |

### Requirements

- Store the original request URL.
- Store the redirected URL.
- Display the redirection status code and message.
- Display the new resource location.
- Simulate permanent and temporary redirection.
- Demonstrate that 307 and 308 preserve the HTTP method.

### Example

Original URL : /api/v1/profile
Redirect URL : /api/v2/profile
Status Code  : 301
Status Name  : Moved Permanently

Message: The requested resource has moved permanently.

### Handle 304 – Not Modified

- Simulate a cached resource.
- Display a 304 response when the resource has not changed.
- Reuse the previously cached response.
- Do not throw a redirection exception for 304.

Note:

3xx responses are not normally errors. Custom redirection
exceptions are used here only for practicing exception handling
when the application cannot automatically follow a redirect.

## : Response Record

Create a positional record named `ApiResponse`.

Include the following information:

- StatusCode
- StatusName
- Message
- Data
- Timestamp

### Requirements

- Return an ApiResponse record for successful requests.
- Display response information using ToString().
- Use a nullable object type for the Data property.
- Return null data for a 204 No Content response.

## : HTTP Response Service

Create a class named `HttpResponseService`.

Implement the following methods:

- ProcessRequest()
- HandleResponse(int statusCode)
- ValidateRequest()
- AuthenticateUser()
- AuthorizeUser()
- FindResource()
- RedirectRequest()
- DisplayResponse()

### HandleResponse() Requirements

- Accept an HTTP status code as a parameter.
- Use a switch statement to identify the status code.
- Return a successful response for supported 2xx codes.
- Process supported 3xx redirection responses.
- Throw the corresponding custom exception for 4xx codes.
- Throw the corresponding custom exception for 5xx codes.
- Throw ArgumentOutOfRangeException for unsupported codes.

## : Exception Handling

Implement the following exception handling concepts:

- try
- catch
- Multiple catch blocks
- finally
- throw
- throw;
- Exception filters using `when`

### Multiple Catch Blocks

Handle exceptions in the following order:

1. Specific custom exceptions
2. RedirectionException
3. ClientErrorException
4. ServerErrorException
5. HttpResponseException
6. Exception

### Exception Filters

Use exception filters to:

- Handle authentication errors with status code 401.
- Handle rate limit errors with status code 429.
- Handle temporary server failures with status code 503.
- Handle gateway timeout errors with status code 504.

### Finally Block

Display the following information after every request:

- Request execution completed.
- Request execution timestamp.
- Total number of processed requests.

## : Menu-Driven Application

Display the following menu repeatedly:

========================================
      HTTP RESPONSE HANDLING SYSTEM
========================================

1. Simulate Successful Response
2. Simulate Redirection Response
3. Simulate Client-Side Error
4. Simulate Server-Side Error
5. Enter Custom HTTP Status Code
6. Display Request History
7. Display Response Statistics
8. Exit

Enter your choice:

### Requirements

- Display available status codes based on the selected category.
- Allow the user to enter a status code.
- Process the response using HttpResponseService.
- Throw and catch the corresponding custom exception.
- Display the response details.
- Continue application execution after handling exceptions.

## 0: Response Statistics

Maintain the following counters:

- Total Requests
- Successful Responses
- Redirection Responses
- Client-Side Errors
- Server-Side Errors

Create a method named `GetResponseStatistics()`.

Return all statistics using a named tuple.

## Sample Expected Outputs

### Successful Response

========================================
            HTTP RESPONSE
========================================

Request URL : /api/profile
Status Code : 200
Status Name : OK
Category    : Success
Message     : Request processed successfully.

Request execution completed.

### Client-Side Error

========================================
          CLIENT-SIDE ERROR
========================================

Request URL : /api/admin/dashboard
Status Code : 403
Status Name : Forbidden
Exception   : ForbiddenException
Message     : You do not have permission to access this resource.

Request execution completed.

### Server-Side Error

========================================
          SERVER-SIDE ERROR
========================================

Request URL : /api/reports
Status Code : 503
Status Name : Service Unavailable
Exception   : ServiceUnavailableException
Message     : Server is temporarily unavailable.

Request execution completed.

### Redirection Response

========================================
          REDIRECTION RESPONSE
========================================

Request URL  : /api/v1/profile
Status Code  : 301
Status Name  : Moved Permanently
Redirect URL : /api/v2/profile
Message      : Resource has moved to a new location.

Request execution completed.

### Response Statistics

========================================
          RESPONSE STATISTICS
========================================

Total Requests       : 20
Successful Responses : 8
Redirection Responses: 3
Client-Side Errors   : 6
Server-Side Errors   : 3

## Mandatory Concepts Checklist

- [ ] Namespaces
- [ ] Classes and Objects
- [ ] Constructors
- [ ] base Keyword
- [ ] Multilevel Inheritance
- [ ] Hierarchical Inheritance
- [ ] Custom Exception Classes
- [ ] HTTP Status Codes
- [ ] Successful Responses
- [ ] Redirection Responses
- [ ] Client-Side Errors
- [ ] Server-Side Errors
- [ ] try-catch-finally
- [ ] Multiple catch Blocks
- [ ] throw Keyword
- [ ] Exception Rethrowing
- [ ] Exception Filters
- [ ] Records
- [ ] Named Tuples
- [ ] Static Variables
- [ ] Switch Statements

## Instructions

- Develop a C# Console Application only.
- Do not use ASP.NET Core or external APIs.
- Do not use databases.
- Simulate HTTP requests and responses.
- Do not use real authentication credentials.
- Create separate classes for custom exceptions.
- Maintain meaningful namespaces and folder structure.
- Do not terminate the application when an exception occurs.
- Test every supported HTTP status code.
