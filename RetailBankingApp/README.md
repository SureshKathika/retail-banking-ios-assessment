A small iOS banking app built with SWIFTUI. You can login using dummy credentials testuser, Password123, and you can see your details and 2 accounts and move between a few tabs.
I used clean arctitecture with three layers Domain, Data and Presentation.
Each layer only depends on the below it so the presentation layer dont know where the data coming from . App container creates the objects and passes them where they needed.
async/await used for network calls
No third party libraries used

App Functionality:
Log in with basic validation and error messages
Homescreen with customers name, email and accounts
Loading and error states with retry option for fresh data
Home, Payments, Crads and profile tabs
Logout

Unit test cases written using XCtest framework and tested with fake and mocks.
