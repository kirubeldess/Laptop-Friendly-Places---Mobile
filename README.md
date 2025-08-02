# Laptop Friendly Places Finder

A Flutter mobile application that helps users find laptop-friendly places in their area. The app uses GebetaMaps and provides detailed information about places suitable for remote work.

##  Features

### Core Features
- **Interactive Map**: View places on an interactive map powered by GebetaMaps
- **Place Details**: View detailed information about each place including:
  - Images gallery
  - Opening hours and days
  - Contact information
  - Coordinates
- **Place Search**: Search for specific places using the search bar(if they're on the list)
- **Route Navigation**: Get directions with visual route display on the map

### Technical Features
- **User API Key Management**: Each user provides their own GebetaMaps api key
- **Real-time Location**: Get current location and navigate to places
- **Modern UI**: Intuitive interface with dark theme


## Technology Stack

- **Framework**: Flutter
- **Maps**: GebetaMaps
- **HTTP Client**: http package
- **Location Services**: geolocator
- **Architecture**: Clean Architecture with Domain-Driven Design

##  Prerequisites

Before running this application, make sure you have:

- **Flutter SDK**: 3.6.0 or higher
- **Gebeta Maps API Key**: Get your API key from [gebeta.app](https://gebeta.app)

##  Installation

### Clone the Repository
```bash
git clone https://github.com/yourusername/laptop_finder_mobile.git
cd laptop_finder_mobile
```

### Install Dependencies
```bash
flutter pub get
```

### Run the Application
```bash
flutter run
```

