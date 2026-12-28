## Project Overview
Developed an automated API testing framework using Playwright, implementing 25+ test cases to validate the functionality, correctness, and reliability of a Public API application (Simple Books API-A Public API).

The framework follows the **Service Object Model (SOM)** design pattern, promoting:
- **Reusability** - Can re-use service methods across multiple test cases.
- **Scalability** - Easier to extend the framework to accommodate additional API endpoints & test scenarios.
- **Maintainability** - Keeps the API service logic separate from test scripts for better organization & easier maintenance.

**Key Value Delivered:**
- Improved API reliability through systematic and repeatable test execution.
- Reduced manual testing effort by automation.
- Enabled identification of API defects and unexpected behavior in the application development stage itself.
- Established a reusable foundation for continuous API quality validation.

*Built an automation solution that helps maintain the quality and reliability of an API application.*

## Playwright Test Report
[View the test execution report here](https://drive.google.com/file/d/1JZj5vRVWeXCV-T64hOaHZsvDVhFOEqRW/view?usp=drivesdk)

## Test Coverage
The framework covers the following API endpoints and test scenarios:
[View the test coverage document](https://docs.google.com/spreadsheets/d/1Y2llmqFAESNWD11UgffHSSq4Cim3z1sJ/edit?usp=drivesdk&ouid=106748532182946809449&rtpof=true&sd=true)

## Authorization & Credentials
The authorization credentials required for protected API endpoints can be obtained through the following process:
### 1. Credential Acquisition 
Send a request to the /api-clients/ endpoint using the API client registration details to obtain the access token.
   - For API Client Registration Details, navigate to [Simple Books API Documentation page](https://github.com/vdespa/introduction-to-postman-course/blob/main/simple-books-api.md#api-authentication). 
### 2. Environment Variables 
Stored the acquired credentials as environment variables rather than being hardcoded into the test scripts.
### 3. Credential Utilization
The stored credentials are retrieved from environment variables and used in test cases that require authorization.

This approach helps to avoid hardcoding the sensitive credentials in the source code & makes credential management easier.

## Tech Stack
- **Playwright** - Test Automation framework
- **TypeScript** - Programming language
- **Node.js** - JavaScript runtime environment

## Project Structure
The framework is organized into following components:
- *services/*: Contains service classes (.ts files) representing different API resources. Each class encapsulates reusable methods for interacting with the respective API endpoints.
- *tests/*: Contains test scripts that utilize the service classes to execute different API test scenarios.
- *utilities/basic-utils.ts*: Contains common utility/helper functions shared across the framework.
- *env.example*: Provides a template for the environment variables required to run the tests.
This structure promotes separation of concerns by keeping API service logic separate from test implementation.
    
## Pre-requisites:
- Node.js - Latest LTS version recommended
- npm (included with Node.js)
- Git (for cloning the repository)

## Installation & Setup:
### 1. Clone the Repository
- `git clone <repo-link>`

### 2. Navigate to the Project Directory
- `cd <project folder>`

### 3. Verify Node.js and npm Installation
- `node --version`
- `npm --version`

### 4. Install Project Dependencies
- `npm ci`
. This installs the project dependencies using the exact versions specified in package-lock.json.

### 5. Configure Environment Variables
- Create a .env file in the project root directory.
- Use env.example as a reference for the required environment variables.
- Populate the .env file with your API credentials and other required configuration values.

Make sure the .env file is included in .gitignore to prevent sensitive information from being pushed to GitHub.

## How to Run Tests:
To execute all test cases inside the tests/ directory:
- `npx playwright test`

## Test Reports:
After test execution, Playwright generates an HTML report. To view the latest HTML test report:
- `npx playwright show-report` 
