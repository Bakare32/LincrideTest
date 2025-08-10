//
//  README.md
//  LincrideTest
//
//  Created by Bakare Waris on 11/08/2025.
//
# LincrideTest

A simple iOS application that displays points of interest (POIs) around a user’s
current location using Apple Maps and the MapKit framework.
Users can
- view their current location on an Apple Map.
- Search for nearby places (e.g., restaurants, cafes, gas stations) using Apple’s
MKLocalSearch API.
- Select a place to see more details (e.g., name, category, address).
- Save favorite locations for offline access using Realm.

### Main Components:
The app consists of three main components:
- The main map view that displays an Apple map.
- A searchbar on top of the map view for taking in user inputs and performing search.
- The results of the user's search are displayed using annotations on the map.
- A details page for displaying details about any of the places that a user selects and users can favorite places.
- A favorites places page for displaying places that users have saved.

# Requirements
- iOS Version ~> 14
- Xcode ~> 16
- Swift ~> 5.5

# Installation
- Clone the repository
```sh
//$ git clone https://github.com/omokagbo/MyPlaces.git
$ cd MyPlaces
$ pod install
```
- Open the file `MyPlaces.xcworkspace` using Xcode and allow xcode to resolve the project and it's dependencies.
- Click on the play button at the top left corner to build and run the project

# Architecture
For this project I made use of an MVVM with Repository Pattern, using depedency injection to ensure separation of concerns and proper decoupling of code around the application. This separation of concern also makes the code easily testable.
I also made use of the coordinator pattern to manage the navigation flow around the app. It also incorporates a bit of clean architecture, Object Oriented Programming and Protocol Oriented Programming.

# Support
The application supports both light and dark modes.

# Dependencies
- Used realm for saving data for offline use

# Performance Improvement
- Proper propagation and handling of errors
- Putting actions where needed
- Displayed favorite places even when user is offline.






