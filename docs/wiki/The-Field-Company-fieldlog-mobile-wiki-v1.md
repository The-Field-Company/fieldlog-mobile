# The-Field-Company/fieldlog-mobile Wiki

Version: 1

## Overview

### Introduction to FieldLog Mobile

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [android/app/src/main/AndroidManifest.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml)
- [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt)
- [ios/Runner/AppDelegate.swift](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift)

</details>

# Introduction to FieldLog Mobile

FieldLog Mobile is a Flutter-based application for scientific field data collection. It employs an offline-first architecture, allowing research and conservation teams to record observations without an active internet connection. The application stores data locally on the device and automatically synchronizes with the FieldLog backend and PowerSync service once connectivity is restored.

Sources: [README.md:1-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L1-L5), [play-store/listing.md:12-14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L12-L14)

## Core Architecture and Data Flow

The application follows an offline-first synchronization pattern. Data entered by the user is persisted to a local database before being synced to external services.

### Offline-First Logic
1.  **Local Storage**: All submissions, including form answers and tally counts, are saved to the device first.
2.  **Synchronization**: The application monitors connectivity and uses PowerSync to upload pending submissions.
3.  **Status Monitoring**: A status indicator informs the user if they are currently online and if their data has successfully uploaded.

Sources: [README.md:3-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L5), [play-store/listing.md:16-19](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L16-L19), [play-store/data-safety.md:8-13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L8-L13)

### Data Flow Diagram

The following diagram illustrates the flow of data from user input to the backend services.

```mermaid
flowchart TD
    User[User Input] --> Forms[Forms/Tally Boards]
    Forms --> LocalDB[(Local Storage)]
    LocalDB --> PowerSync{PowerSync Service}
    PowerSync -- Connectivity Available --> Backend[FieldLog Backend API]
    Backend --> Files[File Storage / Photos]
```
Sources: [README.md:3-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L5), [play-store/data-safety.md:8-13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L8-L13)

## Key Features and Components

FieldLog provides specialized tools for field research, ranging from complex data entry forms to quick tally counters.

| Feature | Description |
| :--- | :--- |
| **Forms** | Supports text, numbers, dates, dropdowns, checkboxes, sliders, and matrices. |
| **Tally Boards** | Provides picture buttons for quick "one-tap" recording of signs or animals. |
| **Photo Capture** | Allows taking photos via camera or selecting from the gallery for specific fields. |
| **Location Tracking** | Records GPS position (latitude, longitude, accuracy) for submissions when enabled. |
| **Session Management** | Users browse and join public sessions or use invite links for private sessions. |

Sources: [play-store/listing.md:21-36](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L21-L36)

### Hardware Integration
The application interacts with device hardware through platform-specific code (Kotlin for Android, Swift for iOS).

*   **Location**: Managed via `com.fieldlog/location` method channel.
*   **Deep Links**: Handles session invites through `com.fieldlog/links`.
*   **Media**: Integrates camera and microphone for data capture.

Sources: [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:24-42](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L24-L42), [ios/Runner/AppDelegate.swift:20-56](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L20-L56), [android/app/src/main/AndroidManifest.xml:2-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L2-L6)

## Configuration and Environment

FieldLog Mobile requires specific backend endpoints to function. These are configured during the build process and cannot be changed by the user within the app.

### Configuration Variables
| Variable | Description |
| :--- | :--- |
| `SERVER_URL` | The URL for the FieldLog Backend API. |
| `POWERSYNC_URL` | The URL for the PowerSync synchronization service. |

Sources: [README.md:10-14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L10-L14), [README.md:37-40](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L37-L40)

### Build and Deployment
The app targets both Android and iOS platforms using Flutter.

```mermaid
graph TD
    Source[Source Code] --> Config[.env.json Configuration]
    Config --> Build{Flutter Build}
    Build --> Android[Android APK/AAB]
    Build --> iOS[iOS Runner]
    Android --> PlayStore[Google Play]
    Android --> FDroid[F-Droid]
```
Sources: [README.md:18-24](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L18-L24), [README.md:65-72](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L65-L72), [README.md:108-112](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L108-L112)

## Technical Requirements

To build and run FieldLog Mobile, the following environment is required:
*   **Flutter SDK**: Version 3.38.7 (as used in CI).
*   **SDKs**: Android SDK for Android; Xcode on macOS for iOS.
*   **Connectivity**: Reachable FieldLog API and PowerSync service instances.
*   **Dart SDK**: Compatible with `^3.10.7`.

Sources: [README.md:7-11](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L7-L11), [pubspec.yaml:7-8](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L7-L8)

## Conclusion

FieldLog Mobile provides a robust solution for field researchers operating in environments with intermittent connectivity. By utilizing a local-first storage strategy and specialized UI components like tally boards, the application ensures data integrity and ease of use in the field. All data is managed through The Field Company's infrastructure, maintaining a strict privacy model with no third-party analytics or ads.

Sources: [play-store/listing.md:43-45](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L43-L45), [play-store/data-safety.md:15-18](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L15-L18)

### Setup and Local Development

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
- [analysis_options.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/analysis_options.yaml)
- [android/app/src/main/AndroidManifest.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml)
- [android/app/src/main/res/xml/network_security_config.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
</details>

# Setup and Local Development

FieldLog Mobile is a Flutter-based application designed for offline-first scientific field data collection. It enables researchers to capture data on-device and synchronize it with the FieldLog backend once internet connectivity is restored.

The development environment requires specific versions of the Flutter SDK and platform-specific tools for Android and iOS builds. Local configuration is managed through environment files that define connections to the FieldLog API and PowerSync services.

Sources: [README.md:3-12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L12)

## Prerequisites and Environment

You must install the following software versions to build and run the application:

*   **Flutter SDK**: Version 3.38.7 (as used in CI).
*   **Dart SDK**: Compatible with `^3.10.7`.
*   **Android SDK**: Required for Android platform builds.
*   **Xcode**: Required on macOS for iOS platform builds.
*   **Backend Services**: A reachable instance of the FieldLog API and the PowerSync service.

Sources: [README.md:7-12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L7-L12), [pubspec.yaml:7-9](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L7-L9)

## Initial Configuration

The application uses a `.env.json` file for local configuration. This file is excluded from version control to prevent committing sensitive local environment data.

1.  Create a local configuration file from the provided example: `cp .env.json.example .env.json`.
2.  Install project dependencies by running: `flutter pub get`.
3.  Execute the app using the configuration file: `flutter run --dart-define-from-file=.env.json`.

Sources: [README.md:17-23](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L17-L23)

### Local Network Connectivity

When developing locally, the app must reach services running on the host machine or a local network.

*   **Android Emulator**: Use the IP `10.0.2.2` to access services on the host machine.
*   **Physical Android Device**: Use `adb reverse tcp:8000 tcp:8000` to bridge the device to a local development server.
*   **Network Security**: The app allows cleartext (HTTP) traffic only for `localhost` and `10.0.2.2`. All other domains require HTTPS.

Sources: [README.md:25-31](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L25-L31), [android/app/src/main/res/xml/network_security_config.xml:5-10](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml#L5-L10), [play-store/data-safety.md:16-19](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L16-L19)

## Project Architecture and Dependencies

The project follows a standard Flutter structure. Core functionalities are provided by several key packages listed in the `pubspec.yaml`.

| Dependency | Purpose |
| :--- | :--- |
| `powersync` | Handles offline data synchronization and local storage. |
| `connectivity_plus` | Monitors the network status (online/offline). |
| `shared_preferences` | Stores simple persistent data. |
| `flutter_secure_storage` | Stores sensitive data like authentication tokens. |
| `image_picker` | Accesses the device camera and gallery. |
| `sentry_flutter` | Error tracking (not used for diagnostics in some builds). |

Sources: [pubspec.yaml:12-32](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L12-L32), [play-store/data-safety.md:46-50](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L46-L50)

### Local Development Flow

The following diagram illustrates the interaction between the mobile client and local development services:

```mermaid
flowchart TD
    subgraph Host_Machine
        API[FieldLog API :8000]
        PS[PowerSync Service]
    end
    subgraph Mobile_Device
        APP[FieldLog App]
        LocalDB[(Local PowerSync DB)]
    end
    APP -->|Sync| LocalDB
    APP -.->|ADB Reverse/10.0.2.2| API
    LocalDB -.->|Sync Protocol| PS
```
The diagram shows how the app stores data locally before syncing with host-based services during development.
Sources: [README.md:3-6, 25-31](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6)

## Platform Specifics

### Android Configuration
The Android application ID is `com.thefieldco.fieldlog`. The `AndroidManifest.xml` defines several required permissions for field data collection:

*   `ACCESS_FINE_LOCATION` and `ACCESS_COARSE_LOCATION` for GPS tracking.
*   `RECORD_AUDIO` for audio notes.
*   `INTERNET` and `ACCESS_NETWORK_STATE` for synchronization.

Sources: [android/app/src/main/AndroidManifest.xml:2-7](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L2-L7), [README.md:83-85](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L83-L85)

### Static Analysis
The project uses `package:flutter_lints/flutter.yaml` for code quality. Static analysis is performed via `flutter analyze`. The configuration excludes the following directories from analysis:
*   `build/`
*   `android/`
*   `ios/`

Sources: [analysis_options.yaml:1-13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/analysis_options.yaml#L1-L13)

## Build Types

| Build Type | Command / Usage | Configuration Method |
| :--- | :--- | :--- |
| **Debug** | `flutter run` | `--dart-define-from-file=.env.json` |
| **Release (Local)** | `flutter build apk --release` | Requires `android/key.properties` |
| **F-Droid** | `flutter build apk --release --android-project-arg=fdroid=true` | `--dart-define` for fixed URLs |

Sources: [README.md:49-53, 76-81](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L49-L53)

The F-Droid build process is unique as it uses fixed build-time values for `SERVER_URL` and `POWERSYNC_URL`, whereas GitHub Actions uses repository secrets for standard release builds.

Sources: [README.md:33-40, 68-74](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L33-L40)

## Summary

Setting up FieldLog Mobile involves configuring a Flutter environment (version 3.38.7) and defining backend endpoints in a `.env.json` file. Developers must use `adb reverse` or specific emulator IPs to connect to local services. The application architecture relies on PowerSync for offline-first data management, ensuring that scientific data is preserved on-device until a network connection allows for a secure HTTPS upload to the FieldLog API.


## System Architecture

### System Architecture Overview

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt)
- [ios/Runner/AppDelegate.swift](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
- [android/app/src/main/AndroidManifest.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml)
- [android/app/src/main/res/xml/network_security_config.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml)
</details>

# System Architecture Overview

FieldLog Mobile is a Flutter-based application designed for offline-first scientific field data collection. The system allows research and conservation teams to record observations without a network connection, storing data locally on the device and synchronizing it with a FieldLog backend once connectivity is restored.

Sources: [README.md:3-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6), [pubspec.yaml:1-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L1-L5)

## Core Components and Infrastructure

The architecture consists of the Flutter mobile application, a PowerSync service for data synchronization, and a FieldLog API for authentication and long-term storage.

```mermaid
flowchart TD
    subgraph Mobile_Device [Mobile Device]
        UI[Flutter UI]
        Cache[(Local Storage)]
        PS_Client[PowerSync Client]
        Native[Native Platform Channels]
    end

    subgraph Backend_Services [Backend Infrastructure]
        PS_Service[PowerSync Service]
        FL_API[FieldLog API]
        File_Storage[File Storage]
    end

    UI --> PS_Client
    PS_Client <--> Cache
    PS_Client <--> PS_Service
    PS_Service <--> FL_API
    UI --> Native
    Native -.-> Location[GPS/System Location]
    UI -- Auth/Submissions --> FL_API
    UI -- Photos --> File_Storage
```
*The diagram above illustrates the high-level interaction between the mobile client and the backend services.*

Sources: [README.md:3-12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L12), [play-store/data-safety.md:7-13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L7-L13)

### Data Synchronization Layer
The application uses the PowerSync SDK to manage offline data persistence and background synchronization. Data recorded in forms or tally boards is first saved to the local device database. When the device detects an internet connection, the PowerSync connector automatically uploads pending submissions.

| Component | Responsibility | Source Reference |
|---|---|---|
| **PowerSync Client** | Manages local SQLite database and sync state. | `pubspec.yaml:20` |
| **PowerSync Connector** | Handles the interface between local data and API. | `play-store/data-safety.md:10` |
| **Local Status Indicator** | Displays whether work is uploaded or pending. | `play-store/listing.md:20` |

Sources: [README.md:3-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6), [play-store/data-safety.md:10](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L10), [play-store/listing.md:20](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L20)

## Platform Integration

The application utilizes native platform channels to access hardware features and OS-level services that are not directly available via Flutter's standard library.

### Location Services
Both Android and iOS implementations use custom method channels (`com.fieldlog/location`) to request high-accuracy GPS coordinates.

- **Android:** Uses `LocationManager` with GPS, Network, and Fused providers. It implements a 10-second timeout for location fixes.
- **iOS:** Uses `CLLocationManager` with `kCLLocationAccuracyBest`. It also implements a 10-second timeout via `DispatchQueue`.

Sources: [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:15-20](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L15-L20), [ios/Runner/AppDelegate.swift:55-65](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L55-L65)

```mermaid
sequenceDiagram
    participant F as Flutter Dart Code
    participant C as Method Channel
    participant N as Native Platform (Host)
    
    F->>C: getCurrentPosition()
    C->>N: Trigger requestCurrentPosition
    Note over N: Start 10s Timer
    N->>N: Activate GPS/Fused Provider
    alt Location Found
        N-->>C: Return Lat/Long/Accuracy
        C-->>F: Position Data
    else Timeout or Error
        N-->>C: Return Error (LOCATION_TIMEOUT)
        C-->>F: Throw Exception
    end
```
*Sequence of a location request through the native bridge.*

Sources: [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:145-210](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L145-L210), [ios/Runner/AppDelegate.swift:105-135](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L105-L135)

### Deep Linking
The system supports app links for joining sessions or opening invites.
- **Android:** Handles `https://fieldlog.thefieldco.com/sessions/` and `/invite/` via `intent-filter` in the `AndroidManifest.xml`.
- **iOS:** Processes incoming URLs through the `AppDelegate` and a `com.fieldlog/links` channel.

Sources: [android/app/src/main/AndroidManifest.xml:41-47](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L41-L47), [ios/Runner/AppDelegate.swift:35-50](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L35-L50)

## Security and Network Configuration

The application enforces secure communication and handles sensitive data according to a strict security model.

### Communication Security
Cleartext (HTTP) traffic is strictly prohibited except for local development addresses (`localhost` and `10.0.2.2`). This is enforced through the Android Network Security Configuration.

```xml
<network-security-config>
    <domain-config cleartextTrafficPermitted="true">
        <domain includeSubdomains="true">localhost</domain>
        <domain includeSubdomains="true">10.0.2.2</domain>
    </domain-config>
    <base-config cleartextTrafficPermitted="false" />
</network-security-config>
```
Sources: [android/app/src/main/res/xml/network_security_config.xml:1-10](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml#L1-L10)

### Authentication and Data Privacy
FieldLog uses a centralized account system. Users authenticate via a dedicated Auth Service that communicates with the FieldLog API.

- **Credentials:** Username and password are sent only to `/api/token/`.
- **Encryption:** All data is encrypted in transit via HTTPS.
- **Storage:** Sensitive tokens are stored using `flutter_secure_storage`.

Sources: [play-store/data-safety.md:7-15](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L7-L15), [pubspec.yaml:28](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L28)

## Build and Deployment Architecture

The project employs a complex versioning and signing strategy to support multiple distribution channels (GitHub, F-Droid, and Google Play).

### Versioning Strategy
Version codes are derived from the `pubspec.yaml` build number to ensure update compatibility across different stores.

| Store | Version Code Formula | Purpose |
|---|---|---|
| **F-Droid / GitHub** | `BuildNumber * 10 + ABI_ID` | Allows per-architecture APKs. |
| **Google Play** | `BuildNumber * 10 + 4` | Ensures Play builds always have the highest priority for updates. |
| **Branch Builds** | `BuildNumber * 10 + 5` | Temporary builds for testing. |

Sources: [README.md:65-75](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L65-L75), [README.md:115-120](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L115-L120)

### Signing Architecture
The app uses a unified signing approach so that installs from any source can update each other.
- **Release Key:** Used for GitHub and F-Droid APKs.
- **Upload Key:** Used to sign Android App Bundles (AAB) for Google Play. Google Play App Signing then applies the Release Key to delivered APKs.

Sources: [README.md:43-55](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L43-L55), [README.md:100-110](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L100-L110)

## Summary

FieldLog Mobile's architecture centers on the **PowerSync** synchronization engine to achieve its offline-first requirement. It utilizes **Flutter Method Channels** for platform-specific hardware access (Location and Audio) and enforces a secure, **HTTPS-only** networking policy. The build system is specifically configured to maintain signature and versioning parity across **F-Droid** and **Google Play** distribution channels.

Sources: [README.md:3-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6), [play-store/data-safety.md:1-20](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L1-L20), [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:15-30](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L15-L30)

### Offline-first Sync Strategy

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
- [fastlane/metadata/android/en-US/full_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt)
- [android/app/src/main/res/xml/network_security_config.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml)
</details>

# Offline-first Sync Strategy

FieldLog utilizes an offline-first synchronization strategy to enable scientific field data collection in remote areas. The application stores all recorded observations and media on the local device before attempting to transmit them to backend services. When the device establishes a network connection, the system automatically synchronizes local data with the FieldLog backend and PowerSync service.

Sources: [README.md:3-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6), [play-store/listing.md:20-22](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L20-L22)

## Data Synchronization Architecture

The architecture relies on local persistence to ensure data integrity during intermittent connectivity. Observations, including form answers and tally counts, are saved locally first. A status indicator within the application informs the user of the current connectivity state and the synchronization status of their work.

### Core Synchronization Flow
The following diagram illustrates the data flow from initial entry to cloud persistence:

```mermaid
flowchart TD
    A[User Input] --> B[Local Device Storage]
    B --> C{Connection Available?}
    C -- No --> B
    C -- Yes --> D[Upload Submissions]
    D --> E[PowerSync Service]
    D --> F[FieldLog API]
    F --> G[Cloud Persistence]
```
The application maintains data on the phone until a successful upload is confirmed by the backend services.
Sources: [README.md:3-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6), [play-store/listing.md:20-22](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L20-L22), [play-store/data-safety.md:12-14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L12-L14)

## Component Roles in Synchronization

Synchronization involves multiple internal services and external dependencies that manage specific data types and states.

| Component | Responsibility | Relevant Files |
|---|---|---|
| PowerSync | Handles real-time data synchronization and local database management | `pubspec.yaml`, `README.md` |
| FieldLog API | Receives form submissions, tally counts, and user authentication tokens | `play-store/data-safety.md` |
| Connectivity Plus | Monitors device network state to trigger synchronization | `pubspec.yaml` |
| Local Storage | Persists data and photos using `shared_preferences` and `path_provider` | `pubspec.yaml` |

Sources: [pubspec.yaml:18-28](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L18-L28), [play-store/data-safety.md:10-16](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L10-L16), [README.md:12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L12)

## Specialized Data Sync Handling

Different types of field data follow specific synchronization paths to optimize for bandwidth and storage constraints.

### Form Data and Tally Counts
Users record observations through structured forms or tally boards. These records are small in size and are uploaded as JSON payloads to the FieldLog API. Every submission includes a `submitted_by` field derived from the authenticated username to maintain an audit trail.
Sources: [play-store/listing.md:24-28](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L24-L28), [play-store/data-safety.md:10-14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L10-L14)

### Media and Large Files
Photos captured via the camera or selected from the gallery are handled separately from form text.
1. The app stores the image file locally.
2. It requests a presigned upload URL from the backend.
3. The app uploads the file directly to FieldLog file storage.
Sources: [play-store/data-safety.md:15](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L15), [pubspec.yaml:26-27](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L26-L27)

### Location Metadata
If a session requires location tracking, the app captures GPS coordinates (latitude, longitude, and accuracy) at the time of submission. This data is embedded within the submission object as `_location` and synced alongside the form answers.
Sources: [play-store/listing.md:32-34](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L32-L34), [play-store/data-safety.md:16](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L16)

## Security and Network Configuration

Synchronization is restricted to secure channels. Production traffic must use HTTPS, as enforced by the Android network security configuration.

```mermaid
sequenceDiagram
    participant App as "Mobile App"
    participant API as "FieldLog API"
    participant Auth as "Auth Service"
    App->>Auth: POST /api/token/ (Credentials)
    Auth-->>App: JWT Token
    Note over App: Data captured offline
    App->>API: POST Submission (with Token)
    API-->>App: 200 OK / Sync Confirmed
```
Cleartext (HTTP) communication is strictly limited to local development environments (`localhost` or `10.0.2.2`).
Sources: [play-store/data-safety.md:10-12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L10-L12), [android/app/src/main/res/xml/network_security_config.xml:4-10](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml#L4-L10)

## Conclusion
The FieldLog offline-first strategy ensures that research and conservation teams can work without interruption in environments without cellular signals. By prioritizing local storage and utilizing PowerSync for background updates, the system guarantees that no data is lost during the transition from offline capture to online synchronization.


## Core Features

### Forms Data Collection

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [lib/screens/form_screen.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/screens/form_screen.dart)
- [lib/services/powersync_connector.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/services/powersync_connector.dart)
- [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt)
- [lib/widgets/field_widgets/file_field_widget.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/widgets/field_widgets/file_field_widget.dart)
</details>

# Forms Data Collection

FieldLog enables offline-first scientific data collection through structured forms and tally boards. The system captures observations, photos, and location data on the mobile device, ensuring data integrity even without network connectivity.

The application stores all captured data locally before synchronizing with the FieldLog backend via the PowerSync service when a connection becomes available.

Sources: [README.md:3-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6), [play-store/listing.md:14-18](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L14-L18)

## Data Collection Mechanisms

FieldLog provides two primary interfaces for data entry: complex forms and tally boards. Teams configure these interfaces within sessions to match specific research requirements.

### Supported Field Types
The form engine supports a wide range of input types to capture diverse scientific data:
*   **Standard Inputs**: Text, numbers, dates, and times.
*   **Selection Controls**: Dropdowns, checkboxes, radio buttons, and switches.
*   **Interactive Controls**: Sliders, star ratings, tags, rankings, and matrices.
*   **Multimedia**: Photo fields utilizing the device camera or gallery.
*   **Tally Boards**: Picture buttons for rapid counting of observations (e.g., animal sightings).

Sources: [play-store/listing.md:21-25](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L21-L25), [fastlane/metadata/android/en-US/changelogs/53.txt:1](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/changelogs/53.txt#L1)

### Submission Metadata
Every form submission automatically includes metadata for audit trails and spatial context:
*   **User Identification**: The `submitted_by` field is stamped with the collector's username.
*   **Geospatial Data**: Latitude, longitude, and accuracy are recorded if the session has location tracking enabled.

Sources: [play-store/data-safety.md:10-14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L10-L14)

## Data Flow Architecture

The data collection process follows an offline-first lifecycle. Data moves from the user interface to local storage, and eventually to remote cloud services.

```mermaid
flowchart TD
    A[User Interface] -->|Enter Data| B[Local Device Storage]
    B -->|Offline| B
    B -->|Connection Detected| C{Data Type}
    C -->|Form Answers| D[FieldLog API via PowerSync]
    C -->|Photos| E[FieldLog File Storage]
    D --> F[Backend Database]
    E --> G[Presigned Storage Bucket]
```
The diagram shows the transition of data from the UI to local storage and its eventual split between the PowerSync connector and file storage services.
Sources: [README.md:3-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6), [play-store/data-safety.md:10-14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L10-L14), [lib/services/powersync_connector.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/services/powersync_connector.dart)

### Synchronization Logic
1.  **Local Save**: All observations are saved to the device immediately upon submission.
2.  **Status Monitoring**: A status indicator informs the user if work has been uploaded or remains local.
3.  **Automatic Upload**: The app automatically pushes pending submissions and photos when a signal returns.

Sources: [play-store/listing.md:14-18](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L14-L18), [README.md:3-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6)

## Component Roles

| Component | Responsibility | Relevant Files |
| :--- | :--- | :--- |
| **Form Screen** | Handles UI rendering and capturing form inputs. | `lib/screens/form_screen.dart` |
| **PowerSync Connector** | Manages the synchronization of form answers and tally counts. | `lib/services/powersync_connector.dart` |
| **File Field Widget** | Handles photo selection and initiates presigned uploads. | `lib/widgets/field_widgets/file_field_widget.dart` |
| **Location Bridge** | Interfaces with native OS APIs to retrieve GPS coordinates. | `MainActivity.kt`, `AppDelegate.swift` |

Sources: [play-store/data-safety.md:10-14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L10-L14), [lib/screens/form_screen.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/screens/form_screen.dart), [lib/services/powersync_connector.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/services/powersync_connector.dart)

## Location Data Acquisition

Location capture is optional and session-dependent. If a user denies location permissions or turns off GPS, the app allows the submission to proceed without spatial data.

```mermaid
sequenceDiagram
    participant FS as Form Screen
    participant LB as Location Bridge (Native)
    participant GPS as Device GPS
    FS->>LB: getCurrentPosition()
    LB->>GPS: Request Fix
    GPS-->>LB: Coordinates + Accuracy
    LB-->>FS: latitude, longitude, accuracy
    Note over FS: Append _location to submission
```
This sequence illustrates the communication between the Dart layer and native platform code to acquire coordinates during form completion.
Sources: [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:143-160](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L143-L160), [play-store/data-safety.md:14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L14)

The `MainActivity.kt` implements a `CurrentLocationRequest` that listens for updates from multiple providers (GPS, Network, Fused) for up to 10 seconds to find the best available accuracy before returning the result to the Flutter environment.

Sources: [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:143-200](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L143-L200)

## Security and Privacy

Data collection is performed over encrypted channels (HTTPS). The app does not utilize third-party analytics, ads, or SDKs that receive user data.

| Data Type | Encryption | Destination |
| :--- | :--- | :--- |
| Form Answers | Encrypted in transit | FieldLog API |
| Photos | Encrypted in transit | FieldLog File Storage |
| Credentials | Encrypted in transit | FieldLog API (`/api/token/`) |

Sources: [play-store/data-safety.md:10-25](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L10-L25)

FieldLog's Forms Data Collection system prioritizes reliable operation in remote environments. By combining a flexible form engine with a robust offline-first synchronization layer, it ensures that scientific observations are captured accurately and safely transferred to team sessions.

### Tally Counts and Boards

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [fastlane/metadata/android/en-US/full_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt)
- [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt)
- [ios/Runner/AppDelegate.swift](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift)
</details>

# Tally Counts and Boards

Tally Boards provide a specialized interface for rapid, one-tap data collection during field research and conservation activities. Unlike structured forms, Tally Boards allow users to record observations—such as animal sightings or environmental signs—by interacting with a grid of picture buttons that track running totals.

This system operates under an offline-first architecture. The application saves every tally count to the local device storage immediately and synchronizes them with the FieldLog backend once internet connectivity is established.

Sources: [play-store/listing.md:21-25](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L21-L25), [README.md:3-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L5), [fastlane/metadata/android/en-US/full_description.txt:3-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt#L3-L5)

## Component Overview

Tally functionality is categorized as a "Session" type. When a team configures a research session, they designate it as either a standard form or a tally board.

### Tally Board Interface
The Tally Board UI consists of several interactive elements:
*   **Picture Buttons**: Graphical representations of the subjects being tracked (e.g., specific animal species).
*   **Tap Interaction**: A single tap increments the count for that specific item.
*   **Running Totals**: Real-time counters displayed on or near the buttons to provide immediate feedback to the user.

Sources: [play-store/listing.md:24-25](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L24-L25), [play-store/listing.md:86-88](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L86-L88)

## Data Architecture and Flow

Tally counts are treated as submissions within the FieldLog ecosystem. The application captures the count, stamps it with metadata, and queues it for synchronization.

### Submission Metadata
Each tally count submission automatically includes specific tracking data:
*   **User Identification**: The system stamps the `submitted_by` field with the username of the logged-in account.
*   **Temporal Data**: Recorded at the moment of the tap.
*   **Geospatial Data**: If the session configuration enables location tracking, the app appends the GPS coordinates to the submission.

Sources: [play-store/data-safety.md:10-12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L10-L12), [play-store/data-safety.md:15-17](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L15-L17)

### Synchronization Logic
The following diagram illustrates the path of a tally count from the user interface to the backend API:

```mermaid
flowchart TD
    A[User Taps Picture Button] --> B[Increment Local Counter]
    B --> C[Create Submission Object]
    C --> D[Store in Local DB]
    D --> E{Network Available?}
    E -- No --> F[Wait for Connectivity]
    E -- Yes --> G[PowerSync Uploads Data]
    G --> H[FieldLog API /api/token/]
    F --> E
```
*This flow demonstrates the offline-first capability where local storage precedes network transmission.*

Sources: [README.md:3-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L5), [play-store/data-safety.md:12-14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L12-L14)

## Location Integration

Tally counts often require spatial context. The application utilizes platform-specific bridges (Kotlin for Android, Swift for iOS) to fetch high-accuracy location data when a tally is recorded in a location-enabled session.

### Location Constraints
*   **Permissions**: The app requests `ACCESS_FINE_LOCATION` (Android) or `CLLocationManager` authorization (iOS).
*   **Optionality**: Users can still submit tally counts even if they deny location permissions, ensuring data collection is not blocked by sensor failure or privacy choices.
*   **Accuracy**: The system attempts to achieve a GPS fix within a 10-second timeout period.

Sources: [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:13-16](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L13-L16), [ios/Runner/AppDelegate.swift:93-100](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L93-L100), [play-store/listing.md:27-29](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L27-L29)

## Technical Specifications

| Feature | Description | Relevant Service/File |
| :--- | :--- | :--- |
| **Sync Service** | PowerSync | `lib/services/powersync_connector.dart` |
| **Auth** | Token-based sign-in | `lib/services/auth_service.dart` |
| **Storage** | Device-local first | `README.md` |
| **Input Type** | Picture buttons | `play-store/listing.md` |
| **Platform Bridge** | MethodChannel | `MainActivity.kt` / `AppDelegate.swift` |

Sources: [play-store/data-safety.md:8-14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L8-L14), [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:29-40](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L29-L40)

## Conclusion

Tally Counts and Boards provide a high-velocity alternative to traditional form entry in the FieldLog Mobile app. By leveraging picture-based inputs and an offline-first synchronization strategy, the system ensures that researchers can accurately record observations in remote environments without manual data entry overhead or reliance on active network connections.

Sources: [play-store/listing.md:20-25](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L20-L25), [README.md:3-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L5)

### Location and GPS Tracking

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [android/app/src/main/AndroidManifest.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml)
- [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt)
- [ios/Runner/AppDelegate.swift](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [fastlane/metadata/android/en-US/full_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt)
</details>

# Location and GPS Tracking

FieldLog provides optional location tracking to record GPS coordinates alongside field observations. The system captures latitude, longitude, and accuracy only when a specific data collection session is configured to require location data.

Users may choose to turn off location services and still submit their data. If enabled, the application stamps the GPS position onto the submission using a `_location` field. The tracking logic is implemented via native platform channels for both Android and iOS to interface with hardware-level GPS providers.

Sources: [play-store/listing.md:36-38](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L36-L38), [play-store/data-safety.md:14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L14), [fastlane/metadata/android/en-US/full_description.txt:7](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt#L7)

## Platform Architecture and Bridge

FieldLog uses a MethodChannel named `com.fieldlog/location` to communicate between the Flutter UI and native code. This bridge handles permission checks, service status, and coordinate retrieval.

### Architecture Overview

The following diagram illustrates the interaction between the Flutter framework and native platform location services:

```mermaid
flowchart TD
    subgraph Flutter_Layer
        FS[Form Screen] --> MC[MethodChannel: com.fieldlog/location]
    end
    subgraph Native_Android
        MA[MainActivity.kt] -- LocationManager --> GP[GPS/Network Providers]
    end
    subgraph Native_iOS
        AD[AppDelegate.swift] -- CLLocationManager --> CL[CoreLocation Services]
    end
    MC --> MA
    MC --> AD
```

Sources: [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:18](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L18), [ios/Runner/AppDelegate.swift:18-20](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L18-L20)

## Android Implementation

On Android, the app requires `ACCESS_FINE_LOCATION` and `ACCESS_COARSE_LOCATION` permissions. The `MainActivity` class implements the `LocationListener` and manages the `LocationManager` to query position data from multiple providers.

### Provider Strategy
The Android implementation attempts to use three specific providers to obtain a fix:
1. `gps`: Hardware GPS.
2. `fused`: System fused location provider.
3. `network`: Cell tower and Wi-Fi based location.

If a fix from `gps` or `fused` returns with an accuracy of 30 meters or less, the app returns the result immediately. Otherwise, it continues listening until a 10-second timeout occurs, then returns the best available fix.

Sources: [android/app/src/main/AndroidManifest.xml:2-3](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L2-L3), [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:144-155](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L144-L155), [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:177-185](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L177-L185)

### Location Request Flow

```mermaid
sequenceDiagram
    participant F as Flutter
    participant M as MainActivity
    participant LM as LocationManager
    F->>M: getCurrentPosition()
    M->>LM: requestLocationUpdates (GPS, Fused, Network)
    activate LM
    alt High Accuracy Fix (<= 30m)
        LM-->>M: onLocationChanged
        M-->>F: Result(lat, lng, accuracy)
    else Timeout (10s)
        M->>M: Use bestLocation
        M-->>F: Result(best fix)
    end
    deactivate LM
```

Sources: [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:22](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L22), [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:130-142](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L130-L142), [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:168-185](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L168-L185)

## iOS Implementation

The iOS implementation utilizes `CLLocationManager` within the `AppDelegate`. It requests "When In Use" authorization to access location data.

### Core Components
*   **FieldLogLocationBridge**: A private class that implements `CLLocationManagerDelegate`.
*   **Desired Accuracy**: Set to `kCLLocationAccuracyBest` for field data collection.
*   **Timeout**: Like Android, iOS maintains a 10-second timeout for location fixes.

Sources: [ios/Runner/AppDelegate.swift:51-56](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L51-L56), [ios/Runner/AppDelegate.swift:115](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L115), [ios/Runner/AppDelegate.swift:121](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L121)

## Permissions and Status

The app identifies three distinct permission states across platforms:
*   `granted`: The user authorized location access.
*   `denied`: The user refused access, but can be asked again.
*   `deniedForever`: The user refused access and selected "Don't ask again" (Android) or the system restricted access (iOS).

### Permission Comparison

| Feature | Android Manifest / iOS Info | Logic Source |
| :--- | :--- | :--- |
| Precise Location | `ACCESS_FINE_LOCATION` | `MainActivity.kt:91` |
| Approximate Location | `ACCESS_COARSE_LOCATION` | `MainActivity.kt:92` |
| Background Location | Not Requested | `play-store/data-safety.md` |
| Settings Access | `ACTION_LOCATION_SOURCE_SETTINGS` | `MainActivity.kt:33` |

Sources: [android/app/src/main/AndroidManifest.xml:2-3](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L2-L3), [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:90-104](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L90-L104), [ios/Runner/AppDelegate.swift:85-95](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L85-L95), [play-store/data-safety.md:37-38](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L37-L38)

## Data Structure

When a location fix is successful, the native platforms return a map containing the following keys to the Flutter environment:

| Field | Type | Description |
| :--- | :--- | :--- |
| `latitude` | Double | The decimal latitude coordinate. |
| `longitude` | Double | The decimal longitude coordinate. |
| `accuracy` | Double | The horizontal accuracy radius in meters. |

Sources: [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:216-218](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L216-L218), [ios/Runner/AppDelegate.swift:135-137](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L135-L137)

## Summary

Location and GPS tracking in FieldLog serves as an optional metadata layer for scientific submissions. By leveraging native APIs and a 10-second polling window with accuracy-based short-circuiting, the app balances the need for precise field coordinates with battery efficiency and user privacy. No location data is collected in the background or shared with third-party analytics.

Sources: [play-store/data-safety.md:14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L14), [fastlane/metadata/android/en-US/full_description.txt:10](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt#L10)

### Photo Capture and Gallery

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [lib/widgets/field_widgets/file_field_widget.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/widgets/field_widgets/file_field_widget.dart)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
- [fastlane/metadata/android/en-US/changelogs/53.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/changelogs/53.txt)
</details>

# Photo Capture and Gallery

FieldLog allows users to collect visual evidence by capturing photos or selecting images from the device gallery. This feature is integrated into data collection forms through specialized photo fields.

The app supports an offline-first approach where images are saved to the device immediately and uploaded to the FieldLog backend when a network connection is available.

Sources: [play-store/listing.md:12-16](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L12-L16), [fastlane/metadata/android/en-US/changelogs/53.txt:1](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/changelogs/53.txt#L1)

## Components and Dependencies

The photo feature relies on specific Flutter packages for hardware interaction and image management.

| Dependency | Purpose |
|---|---|
| `image_picker` | Provides the interface to access the camera and system gallery. |
| `cached_network_image` | Handles displaying images from the network with local caching. |
| `flutter_cache_manager` | Manages the local storage of cached image files. |

Sources: [pubspec.yaml:19-21](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L19-L21)

## User Interface and Interaction

Users interact with the photo feature through `file_field_widget.dart`. This widget provides a button interface to trigger image acquisition.

### Image Acquisition Flow
The app allows users to choose between two primary sources for images:
1.  **Camera**: Captures a new photo directly within the app.
2.  **Gallery**: Selects an existing photo from the device's storage.

```mermaid
flowchart TD
    Start[User Opens Form] --> Field[Locate Photo Field]
    Field --> Choice{Source Selection}
    Choice --> Camera[Open Camera]
    Choice --> Gallery[Open Gallery]
    Camera --> Captured[Capture Image]
    Gallery --> Selected[Select Image]
    Captured --> LocalStore[Save to Device]
    Selected --> LocalStore
    LocalStore --> Sync[Automatic Upload when Online]
```
The application saves captured or selected photos locally on the phone first to ensure functionality in areas without signal.

Sources: [play-store/listing.md:12-16](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L12-L16), [lib/widgets/field_widgets/file_field_widget.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/widgets/field_widgets/file_field_widget.dart)

## Data Management and Privacy

The app handles photo data with specific security and privacy protocols. Photos are only collected in sessions that explicitly include a photo field.

### Upload Process
When a photo is captured or selected, it is uploaded to FieldLog file storage using a presigned upload URL.

```mermaid
sequenceDiagram
    participant App as Mobile App
    participant API as FieldLog API
    participant Store as File Storage
    App->>API: Request Upload (Presigned URL)
    API-->>App: Return Presigned URL
    App->>Store: PUT Image File
    Store-->>App: Upload Confirmation
```

### Data Safety Specifications
The following table describes the data safety attributes for photo data:

| Data Type | Collected | Shared | Purpose | Encryption |
|---|---|---|---|---|
| Photos | Optional | No | App functionality | Encrypted in transit (HTTPS) |

Sources: [play-store/data-safety.md:11](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L11), [play-store/data-safety.md:19-23](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L19-L23), [play-store/data-safety.md:36](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L36)

## Technical Implementation Details

The core logic for managing file-based fields is contained within the `FileFieldWidget`. This widget handles the state of the image field, displaying the selected image or a placeholder if no image is present.

### Implementation Features:
*   **Offline Support**: Photos are queued for upload and stored on-device until a connection is established.
*   **Automatic Sync**: The app triggers uploads automatically once the device returns to online status.
*   **Visual Feedback**: A status indicator in the app informs the user whether their work, including photos, has been successfully uploaded.

Sources: [play-store/listing.md:12-16](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L12-L16), [lib/widgets/field_widgets/file_field_widget.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/widgets/field_widgets/file_field_widget.dart), [play-store/data-safety.md:8](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L8)

## Summary

The Photo Capture and Gallery system provides a reliable method for field workers to document observations visually. By leveraging local storage and automatic background synchronization, the system ensures that no data is lost during offline operations in remote environments.

### Team Sessions Management

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [android/app/src/main/AndroidManifest.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt)
- [ios/Runner/AppDelegate.swift](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift)
- [fastlane/metadata/android/en-US/full_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt)
</details>

# Team Sessions Management

Team Sessions Management coordinates the lifecycle of field data collection activities within FieldLog. A session represents a specific project or task configured by a team, providing the schema for either structured forms or tally boards used by researchers in the field.

The system localizes session data on the mobile device first, enabling offline-first operations. It manages session discovery through public browsing and private invites, coordinates data input types (such as GPS, photos, and form fields), and maintains a synchronization state between local storage and the FieldLog backend services.

Sources: [play-store/listing.md:15-18](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L15-L18), [README.md:1-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L1-L5), [fastlane/metadata/android/en-US/full_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt)

## Session Discovery and Access

Users access sessions through two primary methods: browsing public sessions or using private invite links. Account-level authentication is a prerequisite for joining any session, as accounts are provisioned by The Field Company rather than through in-app registration.

### Invite Links and Deep Linking
The application handles session invites via deep links. The Android manifest configures intent filters to intercept URLs with the path prefixes `/sessions/` and `/invite/` from the `fieldlog.thefieldco.com` host.

```mermaid
flowchart TD
    User[Team Member] -- Clicks Invite Link --> Link[HTTPS Link]
    Link -- Triggers --> OS[Mobile OS]
    OS -- Intent/Universal Link --> App[FieldLog App]
    App -- Resolves Session ID --> Session[Join Session View]
```
The application captures these events using `app_links` and platform channels to navigate the user to the specific session entry.
Sources: [android/app/src/main/AndroidManifest.xml:40-45](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L40-L45), [play-store/listing.md:41-42](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L41-L42), [ios/Runner/AppDelegate.swift:23-45](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L23-L45)

## Session Configurations

Each session is configured with a specific data entry interface. The team defines whether a session uses a linear Form or a Tally Board specialized for rapid observations.

| Configuration Type | Description | Key Features |
| :--- | :--- | :--- |
| **Forms** | Structured data entry covering multiple pages. | Text, numbers, dropdowns, ratings, sliders, matrices, and photo fields. |
| **Tally Boards** | Picture-button grid for single-tap recording. | Quick counts for animal sightings or environmental signs. |
| **Location Tracking** | Conditional capture of GPS coordinates. | Precise or approximate coordinates based on user permission. |

Sources: [play-store/listing.md:19-27](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L19-L27), [play-store/data-safety.md:1-24](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L1-L24)

## Data Collection Flow

The session management logic controls how data is captured, stamped with metadata, and stored locally before synchronization. 

### Metadata Injection
Every submission within a session automatically receives specific metadata to identify the source and author. This includes the username (stamped as `submitted_by`) and location data if the session requires it.

### Location Handling
If a session records location, the app requests GPS telemetry at the time of submission. The system uses a specialized method channel `com.fieldlog/location` to communicate with native location managers on Android and iOS.

```mermaid
sequenceDiagram
    participant App as Flutter Form Screen
    participant Native as Platform Location Bridge
    participant GPS as GPS Hardware
    App->>Native: getCurrentPosition()
    activate Native
    Native->>GPS: Request Location Update
    GPS-->>Native: Latitude/Longitude
    deactivate Native
    Native-->>App: {latitude, longitude, accuracy}
    Note over App: Map coordinates to _location field
```
Sources: [play-store/data-safety.md:9-12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L9-L12), [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:33-40](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L33-L40), [ios/Runner/AppDelegate.swift:65-79](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L65-L79)

## Offline-First Synchronization

Session management relies on a PowerSync connector to maintain data integrity when no network is present. Submissions are saved to local device storage first.

1.  **Local Storage:** Form answers and tally counts are committed to the local database immediately upon submission.
2.  **Status Monitoring:** A status indicator on the home screen reflects whether work is uploaded or pending.
3.  **Automatic Resync:** When `connectivity_plus` detects an active internet connection, the `powersync_connector` automatically uploads pending submissions to the FieldLog API.

| System State | User Action | Data Location |
| :--- | :--- | :--- |
| **Offline** | Record Observation | Saved to local SQLite/PowerSync DB |
| **Online (Syncing)** | Background Upload | Transferring to `/api/` endpoints |
| **Online (Ready)** | Real-time Updates | Local and Remote synchronized |

Sources: [play-store/listing.md:10-13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L10-L13), [README.md:1-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L1-L5), [play-store/data-safety.md:10-12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L10-L12)

## Security and Privacy Control

Sessions enforce strict data boundaries. No analytics or third-party SDKs receive session data. All session communications are encrypted in transit via HTTPS.

*   **Network Security:** Production traffic is restricted to HTTPS only via `network_security_config.xml`.
*   **Permission Scoping:** Location is only requested for sessions that explicitly require it, and approximate location is supported if the user denies precise access.
*   **Account Locking:** The service endpoint is fixed at build-time; users cannot redirect session data to unauthorized servers.

Sources: [play-store/data-safety.md:13-28](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L13-L28), [fastlane/metadata/android/en-US/full_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt), [android/app/src/main/AndroidManifest.xml:13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L13)

## Summary

Team Sessions Management provides the fundamental framework for field research in FieldLog. It abstracts the complexities of offline synchronization, native hardware access (GPS/Camera), and session-specific configurations into a unified user experience. By prioritizing local-first storage and automated background syncing, it ensures that researchers can reliably document observations in remote environments without data loss.

### Authentication and Access Control

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [lib/services/auth_service.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/services/auth_service.dart)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [android/app/src/main/res/xml/network_security_config.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
</details>

# Authentication and Access Control

Authentication and Access Control in FieldLog ensures that only authorized personnel from research and conservation teams can access data collection sessions. The system mandates a FieldLog account for all operations. Since the app does not provide in-app sign-up, organizations must provision accounts externally via The Field Company.

The system manages user identity through secure token exchanges with the FieldLog API. Once authenticated, the app stamps the user's ID on every submission to maintain audit trails. Access control extends to session visibility, where users can browse public sessions or join private ones through specific invitation links.

Sources: [play-store/listing.md:32-34](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L32-L34), [play-store/data-safety.md:12-14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L12-L14)

## Authentication Architecture

FieldLog uses a centralized authentication model where the mobile client communicates with the FieldLog API. The application relies on the `auth_service.dart` component to handle credential transmission and token management.

### Identity Management
Users authenticate using a unique username and password. This sensitive information is transmitted directly to the FieldLog API endpoint `/api/token/`. The application uses the `flutter_secure_storage` package to handle sensitive data locally on the device.

Sources: [play-store/data-safety.md:12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L12), [pubspec.yaml:31](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L31)

### Authentication Flow
The following diagram illustrates the sequence of events during a user sign-in request.

```mermaid
sequenceDiagram
    participant User as "Mobile App UI"
    participant Auth as "AuthService"
    participant API as "FieldLog API"
    
    User->>Auth: Enter Credentials
    Auth->>API: POST /api/token/ (Username, Password)
    alt Success
        API-->>Auth: JWT/Access Token
        Auth-->>User: Navigate to Home
    else Failure
        API--xAuth: Unauthorized Error
        Auth--xUser: Display Error Message
    end
```
The application transmits credentials to the API to receive an access token.
Sources: [play-store/data-safety.md:12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L12), [lib/services/auth_service.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/services/auth_service.dart)

## Access Control and Session Membership

Access to data collection forms is determined by session membership. FieldLog categorizes sessions into two primary types: public and private.

| Session Type | Discovery Method | Access Requirement |
| :--- | :--- | :--- |
| **Public** | Browse within the app | Active FieldLog account |
| **Private** | Invite link from team | Link unique to the session |

Sources: [play-store/listing.md:30-31](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L30-L31)

### Deep Linking for Private Access
The application uses Android Intent Filters to handle access to private sessions. When a user opens a link with the host `fieldlog.thefieldco.com` and path prefixes `/sessions/` or `/invite/`, the mobile app intercepts the request to grant access to the specific session.

Sources: [android/app/src/main/AndroidManifest.xml:42-45](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L42-L45)

## Data Security in Transit

FieldLog enforces strict encryption for all authentication and data submission traffic. 

*   **HTTPS Enforcement**: All production traffic is restricted to HTTPS.
*   **Network Security Configuration**: The Android configuration explicitly disables cleartext traffic for all domains except for local development addresses (`localhost` and `10.0.2.2`).

Sources: [play-store/data-safety.md:20-21](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L20-L21), [android/app/src/main/res/xml/network_security_config.xml:4-10](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml#L4-L10)

## User Data Stewardship

The authentication system is linked to data ownership and deletion rights. Every data submission is permanently associated with the authenticated user.

### Audit Stamping
When a user submits a form or tally count, the system automatically appends the `submitted_by` field containing the user's username. This ensures that every record in the field can be traced back to a specific authenticated actor.

Sources: [play-store/data-safety.md:13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L13)

### Account Deletion
Users cannot delete accounts directly within the mobile interface. They must request account or data deletion through the official privacy portal or via email to the engineering team.

| Action | Method |
| :--- | :--- |
| **Account Deletion** | Request at `https://fieldlog.thefieldco.com/privacy#delete-account` |
| **Partial Data Deletion** | Email `engineering@thefieldco.com` |

Sources: [play-store/data-safety.md:27-28](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L27-L28)

Authentication and Access Control in FieldLog provide a secure foundation for scientific data integrity. By combining mandatory external account provisioning, encrypted token-based authentication, and strict session-based access, the system protects sensitive conservation data while maintaining a clear audit trail of all field activities.


## Data Management and Flow

### PowerSync Integration

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [android/app/src/main/res/xml/network_security_config.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml)
</details>

# PowerSync Integration

FieldLog uses PowerSync to provide an offline-first experience for scientific field data collection. This integration ensures that all recorded observations, such as forms and tally counts, are saved locally on the mobile device first and synchronized with the FieldLog backend when internet connectivity becomes available.

Sources: [README.md:3-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L5), [play-store/listing.md:14-16](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L14-L16)

## Architectural Overview

The PowerSync service acts as the synchronization layer between the Flutter mobile application and the FieldLog backend. It enables the application to function without a persistent network connection by managing a local database that mirrors necessary backend data.

### Offline-First Data Flow
When a user submits data through a form or tally board, the application writes the data to the local PowerSync-managed store. PowerSync monitors the network state and automatically pushes these local changes to the FieldLog API once a connection is established.

The following diagram illustrates the high-level data flow between the mobile app, PowerSync, and the backend:

```mermaid
flowchart TD
    User[User Input] --> App[FieldLog Mobile App]
    App --> LocalDB[(PowerSync Local Store)]
    LocalDB <--> PS[PowerSync Service]
    PS <--> Backend[FieldLog Backend API]
    App -.-> Status[Status Indicator]
    PS -.-> Status
```
The status indicator in the UI informs users whether they are online and if their work has been successfully uploaded.

Sources: [README.md:3-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L5), [play-store/listing.md:18-20](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L18-L20), [play-store/data-safety.md:12-14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L12-L14)

## Configuration and Connectivity

The integration requires specific environment variables and network configurations to communicate with the PowerSync service.

### Environment Variables
The application consumes PowerSync configuration through Dart defines or a `.env.json` file. These values are critical for establishing a connection to the correct service instance.

| Variable | Description | Default (Local/Emulator) |
|---|---|---|
| `POWERSYNC_URL` | The endpoint URL for the PowerSync service instance. | `http://10.0.2.2/powersync` |
| `SERVER_URL` | The base URL for the FieldLog API. | `http://10.0.2.2` |

Sources: [README.md:21-25](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L21-L25), [README.md:86-90](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L86-L90)

### Network Security
On Android, the application limits cleartext traffic to local development addresses. Production traffic to PowerSync and the API must use HTTPS.

```xml
<!-- android/app/src/main/res/xml/network_security_config.xml -->
<domain-config cleartextTrafficPermitted="true">
    <domain includeSubdomains="true">localhost</domain>
    <domain includeSubdomains="true">10.0.2.2</domain>
</domain-config>
<base-config cleartextTrafficPermitted="false" />
```
Sources: [android/app/src/main/res/xml/network_security_config.xml:4-11](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml#L4-L11), [play-store/data-safety.md:19-21](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L19-L21)

## Dependency Management

The integration relies on the `powersync` Flutter package and other supporting libraries to manage local storage and connectivity states.

| Package | Version | Purpose |
|---|---|---|
| `powersync` | `^1.9.0` | Core synchronization and local database management. |
| `connectivity_plus` | `^6.0.0` | Monitors network availability to trigger sync. |
| `path_provider` | `^2.1.0` | Locates the local directory for the SQLite database. |

Sources: [pubspec.yaml:20-22](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L20-L22), [pubspec.yaml:31](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L31)

## Data Synchronization Logic

PowerSync manages the transmission of "Form answers" and "Tally counts." These data types are stamped with the username of the submitter (`submitted_by`) and include optional location data (latitude, longitude, accuracy) if the session requires it.

### Submission Process Sequence
The following sequence describes how a submission is handled by the integration:

```mermaid
sequenceDiagram
    participant UI as Form Screen
    participant PS as PowerSync Connector
    participant LDB as Local SQLite
    participant API as FieldLog API

    UI->>PS: submitData(formData)
    PS->>PS: append(submitted_by, timestamp)
    PS->>LDB: INSERT INTO submissions
    LDB-->>PS: Success
    PS-->>UI: Confirm Saved Locally
    
    Note over PS, API: When Connectivity Available
    PS->>API: POST /api/submissions
    API-->>PS: 201 Created
    PS->>LDB: Mark as Synced / Clear
```

Sources: [play-store/data-safety.md:8-16](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L8-L16), [play-store/listing.md:18-20](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L18-L20)

## Summary
The PowerSync integration is the foundation of FieldLog's offline capability. By utilizing a local-first write strategy and background synchronization, it ensures scientific data is preserved in remote environments regardless of cellular signal strength.

### Presigned File Uploads

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [lib/widgets/field\_widgets/file\_field\_widget.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/widgets/field_widgets/file_field_widget.dart)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [fastlane/metadata/android/en-US/changelogs/51.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/changelogs/51.txt)
</details>

# Presigned File Uploads

Presigned file uploads enable the FieldLog mobile application to transmit binary data, such as photos, directly to FieldLog file storage. This mechanism ensures that large files do not burden the primary API server by using temporary, authorized URLs for direct storage access.

The system supports offline-first data collection. Users capture or select files while offline, and the application manages the upload once a network connection becomes available.

Sources: [README.md:3-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6), [play-store/data-safety.md:12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L12), [play-store/listing.md:16-19](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L16-L19)

## Architectural Overview

The upload process involves the mobile client, the FieldLog API, and a dedicated file storage service. The mobile app requests permission to upload a specific file, receives a presigned URL from the API, and then performs a direct PUT or POST request to the storage provider.

### Components and Dependencies

The application utilizes several Flutter packages to handle file selection, image processing, and network transfers.

| Component | Responsibility |
|---|---|
| `image_picker` | Provides interfaces to capture new photos or select existing ones from the gallery. |
| `file_picker` | Allows users to browse and select generic files from device storage. |
| `http` | Executes the transfer of file data to the presigned storage endpoint. |
| `cached_network_image` | Handles the display and local caching of uploaded or remote images. |

Sources: [pubspec.yaml:23-40](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L23-L40), [play-store/data-safety.md:12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L12)

### Data Flow

When a user interacts with a file field in a form, the application initiates the following sequence:

```mermaid
sequenceDiagram
    participant User
    participant App as Mobile App
    participant API as FieldLog API
    participant Storage as File Storage
    
    User->>App: Select/Capture File
    App->>API: Request Presigned URL
    API-->>App: Return URL & Token
    App->>Storage: Upload Binary Data (PUT/POST)
    Storage-->>App: Confirm Success
    App->>App: Update Local State/Sync Status
```
The diagram shows the interaction between the user, the mobile application, and backend services during a file upload.
Sources: [lib/widgets/field_widgets/file_field_widget.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/widgets/field_widgets/file_field_widget.dart), [play-store/data-safety.md:8-13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L8-L13)

## Implementation Details

### File Field Widget
The `file_field_widget.dart` component serves as the primary user interface for managing file-based inputs in forms. It supports both camera and gallery sources for image data.

*   **Photo Capture**: Uses the device camera to generate new image files.
*   **Gallery Selection**: Accesses the device's existing media library.
*   **State Management**: Tracks whether a file is currently being uploaded or has been successfully stored.

Sources: [lib/widgets/field_widgets/file_field_widget.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/widgets/field_widgets/file_field_widget.dart), [play-store/listing.md:21-23](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L21-L23), [fastlane/metadata/android/en-US/changelogs/51.txt:1](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/changelogs/51.txt#L1)

### Offline Handling and Synchronization
Files are saved locally on the phone before being transmitted. If the device is offline, the application waits for a connection to return before attempting the presigned upload.

*   **Local Storage**: Work is stored on the device first to support offline-first functionality.
*   **Automatic Upload**: The app automatically uploads photos when a connection is restored.
*   **Status Indicators**: The UI displays a status badge indicating if work has been successfully uploaded or is pending.

Sources: [README.md:3-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L5), [play-store/listing.md:16-19](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L16-L19)

## Data Safety and Security

File uploads are restricted to specific session types that define a photo field. All transmissions occur over encrypted HTTPS channels.

| Attribute | Detail |
|---|---|
| **Encryption** | Data is encrypted in transit using HTTPS. |
| **Storage Destination** | FieldLog file storage. |
| **Access Control** | Presigned URLs provide time-limited, specific access to storage buckets. |
| **Privacy** | Photos are only sent to FieldLog's own services; no third-party analytics or SDKs receive file data. |

Sources: [play-store/data-safety.md:12-25](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L12-L25), [play-store/listing.md:34-36](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L34-L36)

## Summary

Presigned file uploads are a core component of the FieldLog mobile app's data collection capabilities. By combining local storage with asynchronous uploads to presigned URLs, the system ensures reliable performance in field environments with intermittent connectivity while maintaining secure, direct access to file storage.

### Data Security and Privacy

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [android/app/src/main/res/xml/network_security_config.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [android/app/src/main/AndroidManifest.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml)
- [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt)
- [ios/Runner/AppDelegate.swift](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift)
</details>

# Data Security and Privacy

FieldLog Mobile implements security measures to protect scientific field data during collection, local storage, and synchronization. The app follows an offline-first architecture, ensuring that data is encrypted in transit and handled according to strict privacy guidelines that exclude third-party analytics or advertisements.

The system restricts data transmission exclusively to services operated by The Field Company. Security configurations at the network level prevent unencrypted traffic for production environments, while granular permission handling manages access to sensitive device sensors like GPS and the microphone.
Sources: [README.md:1-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L1-L5), [play-store/data-safety.md:15-18](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L15-L18)

## Network Security and Encryption

FieldLog enforces the use of HTTPS for all production traffic to ensure data is encrypted in transit. The application configuration explicitly prohibits cleartext (HTTP) traffic, except for defined local development environments.

### Network Configuration
The Android implementation uses a `network_security_config.xml` file to define permitted domains for unencrypted communication.

```xml
<?xml version="1.0" encoding="utf-8"?>
<network-security-config>
    <domain-config cleartextTrafficPermitted="true">
        <domain includeSubdomains="true">localhost</domain>
        <domain includeSubdomains="true">10.0.2.2</domain>
    </domain-config>
    <base-config cleartextTrafficPermitted="false" />
</network-security-config>
```
Sources: [android/app/src/main/res/xml/network_security_config.xml:1-9](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml#L1-L9), [play-store/data-safety.md:18](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L18)

### Data Flow Diagram
The following diagram illustrates how data travels from the mobile device to the backend services.

```mermaid
flowchart TD
    App[FieldLog Mobile] -- "HTTPS (Encrypted)" --> API[FieldLog API /api/token/]
    App -- "HTTPS (Encrypted)" --> PS[PowerSync Service]
    App -- "Presigned Upload (HTTPS)" --> Storage[File Storage]
    
    subgraph The_Field_Company_Infrastructure
        API
        PS
        Storage
    end
    
    subgraph Data_Types
        Credentials[Username/Password]
        Forms[Form Answers/Tally]
        Media[Photos/Files]
    end
    
    Credentials -.-> API
    Forms -.-> PS
    Media -.-> Storage
```
Sources: [play-store/data-safety.md:7-14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L7-L14), [README.md:10-12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L10-L12)

## Data Collection and Handling

FieldLog collects specific user data types required for scientific field operations. This data is only shared with internal services managed by The Field Company.

### Collected Data Types
| Data Category | Specific Type | Purpose | Requirement |
|---|---|---|---|
| Personal Info | User IDs (Username) | Account management, Stamping submissions | Required |
| Credentials | Password | Authentication at `/api/token/` | Required |
| Location | Precise/Approximate coordinates | Georeferencing scientific observations | Optional |
| Photos/Videos | Images | Documentation for photo fields | Optional |
| User Content | Form answers/Tally counts | Core app functionality | Required |

Sources: [play-store/data-safety.md:7-14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L7-L14), [play-store/data-safety.md:32-42](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L32-L42)

### Privacy Protections
*   **No Third Parties:** No analytics, ads, or third-party SDKs receive data. Sources: [play-store/data-safety.md:16](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L16), [play-store/listing.md:38](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L38)
*   **Diagnostic Reports:** The app does not send crash logs or performance data in production. Sources: [play-store/data-safety.md:46-49](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L46-L49), [fastlane/metadata/android/en-US/changelogs/61.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/changelogs/61.txt)
*   **Data Deletion:** Users can request data or account deletion by contacting the engineering team via email. Sources: [play-store/data-safety.md:25-28](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L25-L28)

## Device Permissions

The application requests permissions to access sensitive hardware only when required by a specific field session configuration.

### Permission Flow (Location)
The following sequence diagram represents the location permission request flow between the Flutter UI and the native Android/iOS platforms.

```mermaid
sequenceDiagram
    participant UI as Flutter UI
    participant Bridge as MethodChannel (Location)
    participant OS as Android/iOS OS
    
    UI->>Bridge: requestPermission()
    Bridge->>OS: Check current status
    alt is denied
        Bridge->>OS: Show system dialog
        OS-->>Bridge: Permission Result (Granted/Denied)
    else is granted
        Bridge-->>UI: Return "granted"
    end
    Bridge-->>UI: Update Status
```
Sources: [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:100-118](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L100-L118), [ios/Runner/AppDelegate.swift:94-106](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L94-L106)

### Hardware Access
*   **Location:** Used for georeferencing observations. Users can choose to grant "Approximate" or "Precise" location. Submissions are possible even if location is disabled. Sources: [android/app/src/main/AndroidManifest.xml:2-3](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L2-L3), [play-store/data-safety.md:41-43](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L41-L43)
*   **Microphone:** The app declares the `RECORD_AUDIO` permission but marks the hardware feature as not required for installation. Sources: [android/app/src/main/AndroidManifest.xml:4-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L4-L5)
*   **Internet:** Required for synchronization with PowerSync and API services. Sources: [android/app/src/main/AndroidManifest.xml:6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L6)

## Summary

FieldLog Mobile prioritizes data integrity and user privacy by utilizing HTTPS for all external communications and confining data flow to the developer's infrastructure. By eliminating third-party analytics and providing transparent data safety disclosures, the project ensures that sensitive scientific data remains secure and under the control of the research teams.
Sources: [play-store/data-safety.md:1-20](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L1-L20), [play-store/listing.md:38-39](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L38-L39)


## Frontend Components

### Login Screen Component

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [lib/services/auth_service.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/services/auth_service.dart)
- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [fastlane/metadata/android/en-US/full_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt)
- [android/app/src/main/AndroidManifest.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml)
</details>

# Login Screen Component

The Login Screen Component provides the primary interface for user authentication within FieldLog. It enables users to access scientific field data collection sessions by validating credentials against the FieldLog API.

This component serves as the gateway to the application's offline-first synchronization features. Because accounts are managed centrally by The Field Company, the screen focuses on credential entry rather than self-service sign-up.

## Authentication Architecture

FieldLog uses a centralized authentication model. The mobile application communicates with a fixed backend API endpoint to exchange user credentials for authentication tokens.

### Authentication Flow
The application performs authentication by sending a POST request containing a username and password to the `/api/token/` endpoint. This process is managed by the `auth_service.dart` module.

```mermaid
sequenceDiagram
    participant User as User Interface
    participant Auth as AuthService
    participant API as FieldLog API (/api/token/)
    
    User->>Auth: Enter Credentials
    Auth->>API: POST Username/Password
    alt Successful Login
        API-->>Auth: Return Auth Token
        Auth-->>User: Navigate to Home Screen
    else Failed Login
        API--xAuth: Return 401/Error
        Auth-->>User: Display Error Message
    end
```
Sources: [lib/services/auth_service.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/services/auth_service.dart), [play-store/data-safety.md:12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L12)

### Account Management
FieldLog does not support in-app account creation. Accounts are created and managed by The Field Company for specific research or conservation teams. Users without an account must request access through an external web portal.

| Feature | Description | Source |
| :--- | :--- | :--- |
| **Sign-up** | Not available in-app; requires external request. | [play-store/listing.md:38](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L38) |
| **Credentials** | Uses Username and Password. | [play-store/data-safety.md:12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L12) |
| **Account Deletion** | Requested via email to engineering@thefieldco.com. | [play-store/data-safety.md:27](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L27) |

## Security and Connectivity

The Login Screen requires an active internet connection to validate credentials, although subsequent data collection remains offline-first.

### Data Security in Transit
The application enforces HTTPS for all production traffic to the FieldLog API. Cleartext traffic is strictly restricted to local development environments (`localhost` or `10.0.2.2`).

```mermaid
flowchart TD
    A[Login Request] --> B{Environment?}
    B -- Production --> C[Enforce HTTPS]
    B -- Development --> D[Allow HTTP/Localhost]
    C --> E[FieldLog API]
    D --> E
```
Sources: [play-store/data-safety.md:18](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L18), [android/app/src/main/AndroidManifest.xml:13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L13)

### Permissions
The login and initial session discovery process may trigger permission requests if the backend configuration requires location metadata for the user's assigned sessions.

*   **Internet Access**: Required for credential verification.
*   **Network State**: Used to determine if the login attempt can be processed.

Sources: [android/app/src/main/AndroidManifest.xml:7-8](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L7-L8)

## User Interface Elements

The login interface is designed for simplicity and provides specific links for users who cannot gain entry.

*   **Credential Fields**: Inputs for Username and Password.
*   **Sign-in Button**: Triggers the authentication request to `auth_service.dart`.
*   **Request Access Link**: Redirects users to `https://fieldlog.thefieldco.com/request-access`.
*   **Privacy Policy Link**: Provides access to the privacy policy hosted at `https://fieldlog.thefieldco.com/privacy`.

Sources: [play-store/listing.md:38-41](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L38-L41), [fastlane/metadata/android/en-US/full_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt)

## Integration with Backend Services

The login component is tightly coupled with the backend configuration defined during the build process.

```mermaid
graph TD
    subgraph App_Core [Mobile Application]
        LS[Login Screen] --> AS[Auth Service]
    end
    subgraph Backend [FieldLog Backend]
        AS --> API[FieldLog API]
        API --> PS[PowerSync Service]
    end
    style App_Core fill:#f9f,stroke:#333,stroke-width:2px
```

The `SERVER_URL` and `POWERSYNC_URL` are compiled into the app at build time. Users cannot change the server endpoint from the Login Screen; the application is locked to the specific FieldLog instance provided by the build configuration.
Sources: [README.md:34-40](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L34-L40), [fastlane/metadata/android/en-US/full_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt)

## Summary

The Login Screen Component acts as the secure entry point for the FieldLog mobile application. It handles credential transmission to the `/api/token/` endpoint via `AuthService` and ensures all authentication data is encrypted in transit. By omitting in-app registration, the component maintains a streamlined workflow for professional field teams whose accounts are pre-provisioned by system administrators.

### Home and Session List Screens

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [android/app/src/main/AndroidManifest.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml)
- [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt)
</details>

# Home and Session List Screens

The Home screen serves as the central hub of the FieldLog mobile application. It provides users with a list of available data collection sessions, displays the device's synchronization status, and facilitates navigation to specific forms or tally boards for field research.

Sources: [play-store/listing.md:15-18](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L15-L18), [README.md:1-4](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L1-L4)

## Core Functionality

The Home screen manages the primary workflow of joining and accessing field research sessions. It displays both public sessions and private sessions joined via invite links.

### Session Management and Access
Users interact with the Home screen to browse and select sessions. Each session contains specific configurations for data collection, such as forms or tally boards.

*   **Public Sessions:** Users browse and join sessions available to the general team.
*   **Private Sessions:** Users join private sessions by opening an invite link provided by their team.
*   **Deep Linking:** The application handles external links to sessions and invites via intent filters, routing the user directly to the relevant session within the app.

Sources: [play-store/listing.md:38-40](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L38-L40), [android/app/src/main/AndroidManifest.xml:40-44](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L40-L44)

### Connectivity and Sync Indicators
The Home screen features a status indicator ("Online" badge) that reflects the current state of the device's connection and the progress of data uploads.

*   **Online/Offline Detection:** The app monitors network state and notifies the user via the indicator.
*   **Sync Status:** The indicator shows whether recorded work has been successfully uploaded to the backend or remains saved locally.

Sources: [play-store/listing.md:16-18](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L16-L18), [play-store/listing.md:94](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L94)

## Technical Architecture

The Home and Session screens rely on a hybrid architecture combining Flutter UI components with native platform services for deep linking and connectivity monitoring.

### Deep Link Integration
The application registers specific URL patterns to handle session invites. When a user clicks a `fieldlog.thefieldco.com/sessions/` or `/invite/` link, the `MainActivity` intercepts the intent to open the corresponding screen in the Flutter environment.

```mermaid
flowchart TD
    Link[Invite Link Clicked] --> OS[Android/iOS OS]
    OS --> Manifest[Manifest Intent Filter]
    Manifest --> Activity[MainActivity / AppDelegate]
    Activity --> Flutter[Flutter Route: Home/Session]
    Flutter --> Session[Join/Open Session]
```
The diagram shows how an external URL triggers the transition from the mobile OS to a specific session screen within the app. 
Sources: [android/app/src/main/AndroidManifest.xml:36-45](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L36-L45), [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:66-75](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L66-L75)

### Data Flow for Session Listing
The Session list is populated from the local PowerSync database, which synchronizes with the FieldLog backend.

| Component | Responsibility |
| :--- | :--- |
| **PowerSync Connector** | Manages local SQLite storage and bi-directional sync with the server. |
| **Session List** | Displays available `sessions` stored in the local database. |
| **Online Badge** | Reflects connectivity status using `connectivity_plus`. |

Sources: [play-store/data-safety.md:11](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L11), [README.md:3-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6), [play-store/listing.md:94](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L94)

## Navigation and UI Components

The Home screen contains specific UI elements as defined in the application's store presence and metadata.

### UI Element Summary
| Element | Description | Source |
| :--- | :--- | :--- |
| **Session Cards** | List items representing available research sessions. | [play-store/listing.md:120](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L120) |
| **Online Badge** | A visual indicator showing synchronization and network status. | [play-store/listing.md:94](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L94) |
| **Privacy Link** | Link to the privacy policy, accessible from the home screen. | [play-store/data-safety.md:65](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L65) |

### Navigation Flow
```mermaid
sequenceDiagram
    participant U as User
    participant H as Home Screen
    participant S as Session List
    participant F as Form/Tally Screen

    U->>H: Opens App
    H->>S: Fetch Local Sessions
    S-->>H: Display Session List
    U->>H: Selects Session
    H->>F: Navigate to Data Collection
```
The sequence diagram illustrates the user journey from opening the application to accessing a specific data collection session.
Sources: [play-store/listing.md:38-40](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L38-L40), [play-store/listing.md:120](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L120)

## Location Integration
For sessions requiring geographic data, the Home and Session screens facilitate the request for location permissions. If a session records location, the app adds GPS positions to submissions. This behavior is managed natively through `MainActivity.kt` (Android) and `AppDelegate.swift` (iOS).

*   **Optional Access:** Users can still navigate sessions and submit data even if location permissions are denied.
*   **Permission Status:** The app checks for `ACCESS_FINE_LOCATION` or `ACCESS_COARSE_LOCATION` before enabling tracking within a session.

Sources: [play-store/listing.md:34-36](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L34-L36), [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:100-112](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L100-L112)

## Summary
The Home and Session List screens provide the entry point for field data collection. By integrating local storage via PowerSync, native deep linking for session invites, and clear connectivity indicators, these screens ensure research teams can manage their work efficiently in offline-first environments.

### Dynamic Form Engine UI

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [lib/screens/form\_screen.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/screens/form_screen.dart)
- [lib/widgets/field\_widgets/file\_field\_widget.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/widgets/field_widgets/file_field_widget.dart)
- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt)
</details>

# Dynamic Form Engine UI

The Dynamic Form Engine UI provides a flexible interface for scientific field data collection. It renders varied input types based on session configurations, allowing researchers to record observations with or without network connectivity.

The system prioritizes an offline-first approach. It saves all user entries locally on the device before synchronizing them to the FieldLog backend when a connection becomes available. 
Sources: [README.md:3-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L5), [play-store/listing.md:14-17](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L14-L17)

## Input Components and Field Types

The UI supports a wide range of data entry methods tailored for field research. These range from simple text inputs to complex spatial and multimedia data.

### Supported Field Types

| Field Category | Input Types |
| :--- | :--- |
| **Standard Inputs** | Text, numbers, dropdowns, checkboxes, radio buttons, switches |
| **Selection & Scale** | Sliders, star ratings, tags, rankings, matrices |
| **Temporal** | Date pickers, time pickers |
| **Multimedia** | Photo fields (camera/gallery), audio recording |
| **Specialized** | Tally boards with picture buttons, GPS location |

Sources: [play-store/listing.md:20-24](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L20-L24), [pubspec.yaml:31-33](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L31-L33)

### Multimedia Handling
The `FileFieldWidget` manages photo and file uploads. It interfaces with the device camera and gallery to capture images. In sessions with photo fields, the engine generates presigned upload URLs to transmit files to FieldLog storage.
Sources: [lib/widgets/field_widgets/file_field_widget.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/widgets/field_widgets/file_field_widget.dart), [play-store/data-safety.md:14](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L14)

## Location and Spatial Metadata

The form engine automatically captures spatial metadata if a session is configured for location tracking.

```mermaid
flowchart TD
    Start[User Submits Form] --> CheckLoc{Location Configured?}
    CheckLoc -- Yes --> ReqPerm[Request GPS Permission]
    ReqPerm --> GetPos[Retrieve Latitude/Longitude]
    GetPos --> Attach[Append _location to JSON]
    Attach --> Save[Save Locally]
    CheckLoc -- No --> Save
    Save --> Sync[Upload when Online]
```
The diagram shows the logic flow for attaching GPS metadata to a form submission. 
Sources: [play-store/listing.md:27-29](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L27-L29), [play-store/data-safety.md:15](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L15)

The `MainActivity.kt` (Android) and `AppDelegate.swift` (iOS) provide the native bridge for the Flutter UI to access precise and approximate location data. The engine captures latitude, longitude, and accuracy, but allows form submission even if the user denies location access.
Sources: [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:20-30](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L20-L30), [play-store/data-safety.md:46-48](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L46-L48)

## Data Synchronization and State

The UI provides visual feedback regarding the synchronization status of form submissions.

### Submission Workflow
1. **Local Storage**: Entries are stamped with the username (`submitted_by`) and saved to the local database.
2. **Status Indication**: A status badge indicates whether the device is online and if work is pending upload.
3. **Automatic Sync**: The `PowerSyncConnector` service monitors connectivity and pushes saved JSON payloads to the `/api/sessions/` endpoint.

Sources: [play-store/listing.md:16-17](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L16-L17), [play-store/data-safety.md:12-13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L12-L13)

```mermaid
sequenceDiagram
    participant UI as Form Screen
    participant LocalDB as PowerSync Local
    participant API as FieldLog API
    UI->>LocalDB: Save form JSON + submitted_by
    Note over LocalDB: Data stored while offline
    LocalDB->>API: POST /api/sessions/ (when online)
    API-->>LocalDB: Confirm receipt
    LocalDB-->>UI: Update Status (Uploaded)
```
The sequence diagram illustrates the lifecycle of a form submission from local entry to backend synchronization.
Sources: [lib/screens/form_screen.dart](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/lib/screens/form_screen.dart), [play-store/data-safety.md:12-13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L12-L13)

## Technical Implementation Details

### Permissions
The engine requires several system-level permissions to function, declared in the application manifests:
*   `ACCESS_FINE_LOCATION` and `ACCESS_COARSE_LOCATION` for spatial data.
*   `RECORD_AUDIO` and microphone hardware for audio fields.
*   `INTERNET` and `ACCESS_NETWORK_STATE` for synchronization.

Sources: [android/app/src/main/AndroidManifest.xml:2-7](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L2-L7)

### Navigation and Integration
Users can access specific forms through two primary methods:
*   **Session Browser**: Browsing public sessions within the home screen.
*   **Deep Linking**: Opening invite links (URL scheme `https://fieldlog.thefieldco.com/invite/`) which triggers the app to join private sessions directly.

Sources: [android/app/src/main/AndroidManifest.xml:34-39](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L34-L39), [play-store/listing.md:31-32](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L31-L32)

## Summary
The Dynamic Form Engine UI acts as the primary data entry point for FieldLog, transforming remote session definitions into interactive mobile forms. By combining a wide array of field types with robust offline handling and native hardware integration for location and media, it ensures reliable scientific data collection in remote environments.

### Online/Offline Status Badges

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
- [fastlane/metadata/android/en-US/full_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt)
</details>

# Online/Offline Status Badges

FieldLog uses status badges to provide visual feedback regarding the device's connectivity and the synchronization state of field data. These indicators inform you whether the application is currently connected to the backend services and whether recorded observations have successfully uploaded.

The application follows an offline-first architecture. It saves all data locally on the phone before attempting to sync with the FieldLog API and PowerSync service when a signal is available.

Sources: [play-store/listing.md:16-19](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L16-L19), [README.md:3-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6), [fastlane/metadata/android/en-US/full_description.txt:3-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt#L3-L5)

## Core Connectivity States

The status badges represent three primary conditions related to data synchronization and network availability.

| Badge State | Visual Context | Description |
| :--- | :--- | :--- |
| **Online** | Home Screen | Indicates a persistent connection to the FieldLog backend. |
| **Offline** | Observation Screens | Alerts you that work is saved locally and will upload when a signal returns. |
| **Syncing** | Background/Status Area | Triggers automatic upload of submissions and photos when a connection is restored. |

Sources: [play-store/listing.md:18-19, 87-92](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L18-L19), [fastlane/metadata/android/en-US/full_description.txt:3-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt#L3-L5)

## Connectivity Architecture

FieldLog monitors network state using the `connectivity_plus` package and manages data synchronization via the PowerSync service. The system automatically transitions between local storage and remote synchronization without requiring manual user intervention.

```mermaid
flowchart TD
    A[Field Observation] --> B{Connectivity?}
    B -- No Signal --> C[Local Device Storage]
    B -- Signal Available --> D[PowerSync Connector]
    C --> E[Status: Offline Badge]
    D --> F[FieldLog API]
    F --> G[Status: Online Badge]
    E -.->|Signal Returns| D
```

The diagram illustrates how data flows from an observation to the backend, showing where status badges trigger based on connectivity.

Sources: [pubspec.yaml:26](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L26), [play-store/listing.md:18-19](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L18-L19), [README.md:10](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L10)

## Synchronization Logic

Synchronization occurs automatically when the device transitions from an offline to an online state. The app uses a PowerSync connector to bridge local changes to the remote FieldLog API.

### Submission Workflow
1.  **Record**: You record a form or tally count.
2.  **Persist**: The app saves the data to the internal database.
3.  **Detect**: The system monitors `ACCESS_NETWORK_STATE` to identify connectivity.
4.  **Upload**: When online, the PowerSync connector pushes local records to the API.
5.  **Update**: The status indicator changes to reflect the successful upload.

Sources: [play-store/listing.md:18-19](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L18-L19), [play-store/data-safety.md:10](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L10), [android/app/src/main/AndroidManifest.xml:8](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L8)

### Component Responsibilities

| Component | Responsibility |
| :--- | :--- |
| `connectivity_plus` | Detects changes in internet availability. |
| `powersync` | Handles the bidirectional sync between local and remote SQL data. |
| `Status Indicator` | Renders the specific badge (Online/Offline) based on current connectivity and sync queue. |
| `MainActivity.kt` | Manages low-level system permissions required for network and location reporting. |

Sources: [pubspec.yaml:18, 26](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L18), [play-store/listing.md:19](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L19), [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt)

## Visual Implementation

Status badges appear in specific functional areas of the application to maintain user awareness during field research.

### Home Screen Badge
The Home screen displays the "Online" badge when the device is successfully communicating with the FieldLog server. This provides confidence that existing sessions are up to date.
Sources: [play-store/listing.md:87](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L87)

### Offline Warning
When you are working without a signal, the app displays a specific message: "Saved locally, will upload when online." This ensures you know that data loss is prevented even in remote areas.
Sources: [play-store/listing.md:92](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L92)

```mermaid
sequenceDiagram
    participant U as User
    participant App as FieldLog App
    participant DB as Local Storage
    participant API as FieldLog API

    U->>App: Submits Data
    App->>DB: Save observation
    Note right of App: Display "Offline" Badge
    DB-->>App: Confirmation
    loop Connectivity Check
        App->>App: Monitor Network
    end
    App->>API: Signal Found: Upload Data
    API-->>App: Sync Successful
    Note right of App: Display "Online" Badge
```

The sequence diagram tracks the lifecycle of a submission from the initial offline save to the final online confirmation.

Sources: [play-store/listing.md:18-19](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L18-L19), [play-store/data-safety.md:10](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L10)

## Summary

The Online/Offline Status Badges are critical components of the FieldLog user interface, providing real-time visibility into the "offline-first" data lifecycle. By integrating network state monitoring with local persistence, the app ensures that research teams can collect data in any environment while remaining informed about the synchronization status of their work.


## Backend Systems

### FieldLog API Interactor

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [android/app/src/main/AndroidManifest.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml)
- [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt)
- [ios/Runner/AppDelegate.swift](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
</details>

# FieldLog API Interactor

The FieldLog API Interactor manages all network communication between the mobile application and the FieldLog backend services. It enables offline-first data collection by storing work locally and synchronizing submissions when a network connection becomes available.

The system communicates with two primary backend components: the FieldLog REST API and the PowerSync service. The REST API handles authentication and file storage, while PowerSync facilitates real-time, bi-directional synchronization of field observations, forms, and tally counts.
Sources: [README.md:3-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6), [play-store/data-safety.md:7-13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L7-L13)

## Core Connectivity Components

The interactor relies on specific service classes and platform-specific bridges to manage data transmission and hardware integration.

### Service Architecture
The application separates concerns across several key service files:
*   **Authentication Service**: Manages user credentials and token exchange at the `/api/token/` endpoint.
*   **PowerSync Connector**: Synchronizes form answers and tally counts between the local database and the FieldLog API.
*   **File Storage Interactor**: Handles photo uploads via presigned URLs to FieldLog's file storage.
*   **Location Bridge**: Captures GPS coordinates (latitude, longitude, accuracy) to embed within submissions.
Sources: [play-store/data-safety.md:7-13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L7-L13), [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:33-43](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L33-L43)

### Data Flow Diagram
The following diagram illustrates the flow of data from the mobile device to the backend services.

```mermaid
flowchart TD
    subgraph MobileDevice [Mobile Device]
        UI[Form/Tally UI] --> LocalDB[(Local Storage)]
        LocalDB --> PS_Sync[PowerSync Connector]
        UI --> Media[File Field Widget]
        UI --> Loc[Location Bridge]
    end

    subgraph Backend [FieldLog Backend]
        PS_Sync <--> PS_Service[PowerSync Service]
        PS_Service <--> MainAPI[FieldLog API]
        Auth[Auth Service] <--> MainAPI
        Media --> S3[File Storage]
    end

    Auth -- Tokens --> UI
    Loc -- Coords --> UI
```
The application prioritizes local storage before attempting any network synchronization to ensure functionality in remote areas.
Sources: [README.md:3-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6), [play-store/listing.md:17-21](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L17-L21)

## API Endpoints and Interactions

The application interacts with specific endpoints to perform account management and data persistence operations.

| Endpoint | Method | Component | Purpose |
| :--- | :--- | :--- | :--- |
| `/api/token/` | POST | `auth_service.dart` | Exchanges username/password for session tokens. |
| `/powersync` | Stream | `powersync_connector.dart` | Synchronizes local changes with the remote database. |
| Presigned URL | PUT | `file_field_widget.dart` | Uploads photos directly to cloud storage. |
| `/sessions/` | GET | `AndroidManifest.xml` | Handles deep links for joining specific field sessions. |
Sources: [play-store/data-safety.md:7-13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L7-L13), [android/app/src/main/AndroidManifest.xml:42-45](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L42-L45), [README.md:65-68](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L65-L68)

### Authentication Sequence
The authentication process is a prerequisite for all other API interactions.

```mermaid
sequenceDiagram
    participant User as User Interface
    participant Auth as Auth Service
    participant API as FieldLog API

    User->>Auth: Enter Credentials
    Auth->>API: POST /api/token/
    alt Success
        API-->>Auth: JWT / Session Token
        Auth-->>User: Grant Access
    else Failure
        API--xAuth: Error 401/403
        Auth-->>User: Show Error
    end
```
Accounts are provisioned by The Field Company; there is no self-registration within the application.
Sources: [play-store/data-safety.md:7-13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L7-L13), [play-store/listing.md:41-43](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L41-L43)

## Network Security and Configuration

The interactor enforces strict security protocols and relies on build-time configurations for service discovery.

### Security Implementation
*   **Encryption**: All data is encrypted in transit using HTTPS.
*   **Network Security Config**: The Android manifest restricts cleartext traffic, allowing it only for `localhost` and specific emulator addresses (`10.0.2.2`).
*   **Data Isolation**: No third-party SDKs, analytics, or ad networks receive data; all transmissions go to The Field Company services.
Sources: [play-store/data-safety.md:15-18](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L15-L18), [android/app/src/main/AndroidManifest.xml:13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L13)

### Build Configuration
The interactor determines service URLs at build time using Dart defines. These values are typically stored in a `.env.json` file.

| Configuration Key | Description | Usage |
| :--- | :--- | :--- |
| `SERVER_URL` | Base URL for the FieldLog REST API | Auth, deep linking, and general API calls. |
| `POWERSYNC_URL` | Endpoint for the PowerSync synchronization service | Real-time data sync. |
Sources: [README.md:16-20](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L16-L20), [README.md:65-68](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L65-L68)

## Platform Specific Bridges

The API interactor leverages native code on Android and iOS to gather metadata for submissions, specifically location data.

### Location Capture Flow
When a session requires location tracking, the interactor invokes native methods to retrieve GPS coordinates.

```mermaid
flowchart TD
    A[Flutter App] -- MethodChannel --> B{Platform}
    B -- Android --> C[MainActivity.kt]
    B -- iOS --> D[AppDelegate.swift]
    C --> E[LocationManager]
    D --> F[CLLocationManager]
    E -- Result --> G[Lat, Lon, Accuracy]
    F -- Result --> G
    G -- Callback --> A
```
Sources: [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt:33-43](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt#L33-L43), [ios/Runner/AppDelegate.swift:15-30](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L15-L30)

## Summary

The FieldLog API Interactor provides a robust communication layer that enables scientific data collection in environments with unreliable connectivity. It combines a local-first PowerSync architecture with secure RESTful authentication and platform-native hardware integration. By enforcing build-time endpoint configuration and HTTPS-only transit, the system maintains data integrity and security for research and conservation teams.
Sources: [README.md:3-6](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L3-L6), [play-store/listing.md:17-21](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L17-L21), [play-store/data-safety.md:15-18](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L15-L18)


## Deployment and Infrastructure

### Environment Variables Configuration

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [android/app/src/main/res/xml/network_security_config.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml)
- [android/app/src/main/AndroidManifest.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml)
</details>

# Environment Variables Configuration

Environment variables in FieldLog Mobile define the connection endpoints for backend services and configure the build environment for different distribution platforms. These variables allow the app to point to specific instances of the FieldLog API and PowerSync service during development, automated builds, and production releases.

Sources: [README.md:1-20](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L1-L20), [play-store/data-safety.md:10-15](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L10-L15)

## Local Development Configuration

For local development, the application manages environment variables through a JSON file. You create a local `.env.json` file from a template and pass it to the Flutter compiler using the `--dart-define-from-file` flag.

### Local Setup Process
1. Copy the example configuration: `cp .env.json.example .env.json`.
2. Edit `.env.json` with valid URLs for your specific environment.
3. Launch the app with the configuration: `flutter run --dart-define-from-file=.env.json`.

Sources: [README.md:20-25](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L20-L25)

### Network Configuration for Development
Local development often requires connecting to services running on the host machine or a local network. The Android manifest and network security configuration allow unencrypted traffic specifically for these local addresses.

```mermaid
graph TD
    subgraph Device/Emulator
        App[FieldLog App]
    end
    subgraph Host_Machine
        API[FieldLog API :8000]
        PS[PowerSync Service]
    end
    App -- "10.0.2.2 (Android Emulator)" --> API
    App -- "localhost (iOS/Web)" --> API
    App -- "ADB Reverse (Physical Android)" --> API
```
The diagram shows how the mobile application reaches local backend services depending on the hardware or emulation environment used.

Sources: [README.md:28-35](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L28-L35), [android/app/src/main/res/xml/network_security_config.xml:4-9](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml#L4-L9)

## Build-Time Environment Variables

Key service URLs are compiled into the application at build time. These variables are mandatory for the application to sync data and authenticate users.

| Variable Name | Description | Used In |
|---|---|---|
| `SERVER_URL` | Base URL for the FieldLog API (e.g., `https://fieldlog.thefieldco.com`) | `lib/services/auth_service.dart`, `lib/screens/form_screen.dart` |
| `POWERSYNC_URL` | Endpoint for the PowerSync synchronization service | `lib/services/powersync_connector.dart` |
| `GLITCHTIP_DSN` | Data Source Name for error tracking (Optional) | Error reporting services |

Sources: [README.md:38-42](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L38-L42), [README.md:85-90](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L85-L90), [play-store/data-safety.md:10-15](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L10-L15)

## CI/CD and Secret Management

GitHub Actions utilizes repository secrets to inject environment variables and credentials into the build process. These secrets are required for signing APKs/AABs and defining production endpoints.

### Secret Categories
*   **Service Endpoints:** `SERVER_URL`, `POWERSYNC_URL`.
*   **Signing Credentials:** `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `UPLOAD_KEYSTORE_BASE64`, `UPLOAD_KEY_ALIAS`, etc.

### Automated Workflow Logic
```mermaid
flowchart TD
    Trigger[Push Tag v*] --> Auth[Load GitHub Secrets]
    Auth --> Build[flutter build apk/appbundle]
    Build --> Define[Inject --dart-define values]
    Define --> Sign[Sign with Release/Upload Key]
    Sign --> Release[Publish to GitHub/Google Play]
```
The workflow ensures that production builds are consistently configured with the correct service URLs and signed with the official project keys.

Sources: [README.md:38-55](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L38-L55), [README.md:118-125](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L118-L125)

## F-Droid Specific Configuration

F-Droid builds do not use GitHub Secrets. Instead, configuration values must be passed as public build-time arguments in the F-Droid recipe. This ensures the build is reproducible.

To generate an F-Droid compatible build, the variables are passed via the command line:
```bash
flutter build apk --release \
  --android-project-arg=fdroid=true \
  --dart-define=SERVER_URL=https://fieldlog.thefieldco.com \
  --dart-define=POWERSYNC_URL=https://fieldlog.thefieldco.com/powersync
```
Sources: [README.md:80-95](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L80-L95)

## Security and Persistence

Environment variables related to network traffic are strictly enforced via the `network_security_config.xml`. Production traffic is limited to HTTPS, while HTTP is explicitly restricted to `localhost` and `10.0.2.2`.

| Configuration | Setting | File |
|---|---|---|
| Cleartext Traffic | `false` (Base Config) | `network_security_config.xml` |
| Domain Whitelist | `localhost`, `10.0.2.2` | `network_security_config.xml` |
| Environment Storage | `.env.json` (Ignored by Git) | `.gitignore` (referenced in `README.md`) |

Sources: [android/app/src/main/res/xml/network_security_config.xml:4-10](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/res/xml/network_security_config.xml#L4-L10), [README.md:26](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L26)

The environment variable system provides a flexible framework for managing backend connectivity across development, F-Droid, and Google Play environments while maintaining security through build-time injection.

### GitHub Actions Workflows

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
- [analysis_options.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/analysis_options.yaml)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
</details>

# GitHub Actions Workflows

GitHub Actions automate the build, signing, and release processes for the FieldLog mobile application. These workflows manage Android APK generation for branch builds, tagged GitHub releases, and Android App Bundles (AAB) for Google Play distribution.

The automation suite ensures that builds are consistent with F-Droid's reproducible build requirements and that releases are correctly signed using repository secrets.

Sources: [README.md:37-41](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L37-L41), [README.md:65-72](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L65-L72)

## Workflow Architecture and Triggers

The project utilizes three primary workflow types triggered by different Git events. Branch builds provide continuous integration for development, while tag-based triggers manage formal releases to GitHub and Google Play.

```mermaid
flowchart TD
    Push[Push to Branch] --> BranchBuild[Branch Build Workflow]
    Tag[Push v* Tag] --> ReleaseAndroid[release-android.yml]
    Tag --> ReleasePlay[release-play.yml]
    PR[Pull Request] --> DryRun[Dry Run Build]

    BranchBuild --> Artifact1[Universal APK Artifact]
    ReleaseAndroid --> Artifact2[GitHub Release APKs per ABI]
    ReleasePlay --> Artifact3[Signed Play Store Bundle]
```
The diagram shows how Git events trigger specific build and release pipelines.
Sources: [README.md:46-51](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L46-L51), [README.md:94-96](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L94-L96)

### Build Types and Versioning

Builds use specific versioning logic to ensure compatibility and upgrade paths between different distribution channels.

| Build Type | Artifact | Version Code Logic | Retention |
| :--- | :--- | :--- | :--- |
| **Branch Build** | Universal APK | `(Build Number × 10) + 5` | 30 Days |
| **GitHub Release** | Split APKs (per ABI) | `(Build Number × 10) + ABI` | Permanent (Release) |
| **Google Play** | App Bundle (AAB) | `(Build Number × 10) + 4` | 90 Days |

Sources: [README.md:52-54](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L52-L54), [README.md:73-75](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L73-L75), [README.md:104-106](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L104-L106)

## Android Release Workflows

The release process involves two distinct workflows defined in the `.github/workflows/` directory.

### GitHub Release (release-android.yml)
This workflow builds one APK per ABI (armeabi-v7a, arm64-v8a, x86_64). It utilizes the F-Droid build server image to ensure the environment matches the F-Droid recipe exactly. The workflow performs several validation steps:
1. Validates the version code.
2. Checks the signing certificate.
3. Performs F-Droid's signature-copy check.
4. Signs the APKs with the release key stored in secrets.

Sources: [README.md:46-51](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L46-L51), [README.md:73-75](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L73-L75)

### Google Play Release (release-play.yml)
Triggered by `v*` tags, this workflow generates an Android App Bundle (AAB) for the Play Store. It enforces strict pre-build and post-build checks:
- **Pre-build:** The tag must match the version in `pubspec.yaml` and all required secrets must be present.
- **Post-build:** The bundle must be signed with the upload key and have a correct version code.

Sources: [README.md:94-103](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L94-L103), [pubspec.yaml:5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L5)

## Security and Secrets Management

Workflows rely on Repository Actions Secrets for environment configuration and code signing. These secrets do not transfer between repositories and must be configured manually in **Settings → Secrets and variables → Actions**.

### Required Secrets

| Secret Name | Purpose |
| :--- | :--- |
| `SERVER_URL` | FieldLog API endpoint URL |
| `POWERSYNC_URL` | PowerSync service URL |
| `KEYSTORE_BASE64` | Base64 encoded release signing keystore |
| `KEYSTORE_PASSWORD` | Password for the release keystore |
| `UPLOAD_KEYSTORE_BASE64` | Base64 encoded Play Store upload key |
| `UPLOAD_KEYSTORE_PASSWORD`| Password for the upload keystore |
| `UPLOAD_KEY_ALIAS` | Alias for the upload key (typically `upload`) |
| `UPLOAD_KEY_PASSWORD` | Password for the specific upload key alias |

Sources: [README.md:40-45](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L40-L45), [README.md:56-61](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L56-L61), [README.md:86-90](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L86-L90)

## Continuous Integration and Quality Control

The project uses static analysis to maintain code quality before builds. The `flutter analyze` command is used to check for errors, warnings, and lints defined in the project configuration.

```mermaid
sequenceDiagram
    participant CI as GitHub Action
    participant Flutter as Flutter SDK
    participant Linter as Dart Analyzer
    
    CI->>Flutter: flutter pub get
    Flutter-->>CI: Dependencies ready
    CI->>Linter: flutter analyze
    Linter-->>CI: Analysis Results
    alt Success
        CI->>Flutter: flutter build
    else Lint Errors
        CI-xCI: Fail Workflow
    end
```
The sequence shows the validation steps performed during a workflow run.
Sources: [analysis_options.yaml:1-10](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/analysis_options.yaml#L1-L10), [README.md:27-29](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L27-L29)

### Analysis Configuration
The analyzer is configured via `analysis_options.yaml` to include `package:flutter_lints/flutter.yaml`. It excludes generated directories such as `build/`, `android/`, and `ios/` from analysis to focus on source code quality.

Sources: [analysis_options.yaml:11-16](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/analysis_options.yaml#L11-L16)

## Summary
GitHub Actions in this repository provide a structured pipeline for transforming Dart and Flutter source code into production-ready mobile applications. By utilizing specific versioning offsets, the workflows maintain a clear hierarchy between F-Droid, GitHub, and Google Play versions, allowing users to transition between installation sources without data loss.

### Android Builds and Keystore Management

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [android/app/src/main/AndroidManifest.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/kotlin/com/fieldlog/fieldlog_mobile/MainActivity.kt)

</details>

# Android Builds and Keystore Management

FieldLog uses a structured build and signing process to ensure secure distribution across GitHub, F-Droid, and Google Play. The system manages two distinct types of keys: a release key for GitHub and F-Droid (used by Play App Signing) and an upload key specifically for Google Play Console submissions.

The build process is automated via GitHub Actions, which utilizes repository secrets to inject environment configurations and base64-encoded keystores during the CI/CD pipeline. Sources: [README.md:1-10](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L1-L10), [README.md:43-50](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L43-L50)

## Build Environment Configuration

FieldLog requires specific environment variables for both local development and automated builds. Local builds use a `.env.json` file, while CI builds rely on GitHub Actions secrets.

### Required Secrets and Variables

The following table lists the critical configuration values required for a successful Android build:

| Secret / Variable Name | Purpose | Usage Context |
| :--- | :--- | :--- |
| `SERVER_URL` | FieldLog API endpoint | App runtime |
| `POWERSYNC_URL` | PowerSync service endpoint | Data synchronization |
| `KEYSTORE_BASE64` | Base64 encoded release keystore | APK signing (GitHub/F-Droid) |
| `KEYSTORE_PASSWORD` | Password for release keystore | Build signing step |
| `UPLOAD_KEYSTORE_BASE64`| Base64 encoded Play upload key | AAB signing (Google Play) |

Sources: [README.md:45-48](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L45-L48), [README.md:65-70](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L65-L70)

### Local Build Procedure

To perform a local release build, you must configure `android/key.properties` and `android/fieldlog-release.jks`. These files are sensitive and are excluded from version control.

1. Create `.env.json` from the provided example.
2. Ensure the keystore file exists in the `android/` directory.
3. Execute the build command:
   ```bash
   flutter build apk --release --dart-define-from-file=.env.json
   ```
Sources: [README.md:32-35](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L32-L35), [README.md:73-77](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L73-L77)

## Build Variants and Versioning

FieldLog generates multiple distribution artifacts, each with a specific versioning logic to ensure seamless updates across different platforms.

```mermaid
flowchart TD
    BuildNum[pubspec.yaml build number] --> Factor[Multiply by 10]
    Factor --> GHA[GitHub/F-Droid APKs]
    Factor --> GPA[Google Play Bundle]
    GHA --> GHA_Final[Base + ABI Code]
    GPA --> GPA_Final[Base + 4]
    
    subgraph ABICodes [ABI Suffixes]
        V7[armeabi-v7a: 1]
        V8[arm64-v8a: 2]
        X86[x86_64: 3]
    end
```
*Note: This diagram illustrates the version code generation logic derived from build metadata.*

### Version Code Logic
*   **GitHub/F-Droid APKs**: Calculated as `(build_number * 10) + ABI_Suffix`. Branch builds use `(build_number * 10) + 5`.
*   **Google Play Bundle**: Calculated as `(build_number * 10) + 4`. This ensures the Play Store version is higher than local/F-Droid APKs, allowing users to transition to Play Store updates without uninstallation.

Sources: [README.md:58-62](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L58-L62), [README.md:83-86](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L83-L86), [README.md:121-125](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L121-L125)

## Keystore Management

FieldLog employs a dual-key strategy to maintain compatibility across distribution channels while satisfying Google Play's security requirements.

### Release Keystore
The release keystore signs APKs distributed via GitHub and F-Droid. This key must remain consistent across updates to allow Android to verify the package signature during an "update-in-place" installation. Google Play App Signing also uses this key to sign the final APKs delivered to end-users.
Sources: [README.md:50-53](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L50-L53), [README.md:134-136](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L134-L136)

### Google Play Upload Key
The upload key is used exclusively to sign the Android App Bundle (AAB) before uploading to the Play Console. Google verifies this signature before re-signing the application with the release key.

**Upload Key Generation Command:**
```bash
keytool -genkeypair -v -keystore upload-keystore.jks -storetype PKCS12 \
  -alias upload -keyalg RSA -keysize 4096 -validity 10000
```
Sources: [README.md:105-108](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L105-L108)

## Distribution Channels

### F-Droid Builds
F-Droid builds are compiled from public source tags. Unlike GitHub Actions, F-Droid does not have access to repository secrets. Environment URLs are passed as build-time arguments (`--dart-define`). F-Droid produces an unsigned APK which is then verified against the GitHub release via a "signature-copy" check to ensure reproducibility.
Sources: [README.md:79-88](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L79-L88), [README.md:98-101](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L98-L101)

### Google Play Console
Automated deployments to Google Play are triggered by `v*` tags via `.github/workflows/release-play.yml`. The bundle is signed with the upload key and must match the versioning constraints specified in `pubspec.yaml`.
Sources: [README.md:113-118](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L113-L118)

### Comparison of Artifacts

| Feature | GitHub Release | F-Droid | Google Play |
| :--- | :--- | :--- | :--- |
| Format | APK (per ABI) | APK (per ABI) | AAB (Bundle) |
| Signing Key | Release Key | Release Key | Upload Key (initially) |
| Version Suffix | 1, 2, or 3 | 1, 2, or 3 | 4 |
| Configuration | GHA Secrets | Build Args | GHA Secrets |

Sources: [README.md:55-60](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L55-L60), [README.md:83-85](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L83-L85), [README.md:121-123](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L121-L123)

## Summary

The FieldLog build system ensures that all distribution channels—GitHub, F-Droid, and Google Play—deliver applications with a unified signature. By leveraging GitHub Actions secrets for keystore management and implementing a tiered versioning system, the project supports secure, reproducible builds that allow users to transition between distribution platforms without data loss or reinstallation. 
Sources: [README.md:100-103](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L100-L103), [README.md:134-136](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L134-L136)

### F-Droid Publishing Pipeline

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
- [fastlane/metadata/android/en-US/changelogs/31.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/changelogs/31.txt)
- [fastlane/metadata/android/en-US/short_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/short_description.txt)
- [android/app/src/main/AndroidManifest.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml)
</details>

# F-Droid Publishing Pipeline

The F-Droid publishing pipeline automates the delivery of FieldLog Mobile to the F-Droid store. It ensures builds are reproducible and match GitHub release artifacts while maintaining the requirements of the F-Droid ecosystem.

The pipeline relies on public source tags and specific build configurations to produce unsigned APKs. These APKs are subsequently processed by F-Droid's build infrastructure or matched against GitHub releases for signature verification.

Sources: [README.md:61-64](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L61-L64)

## Build Requirements and Environment

F-Droid builds require a public source tag. Unlike Google Play or branch builds, F-Droid builds cannot access GitHub Actions secrets. All necessary configuration, such as API URLs, must be provided as build-time values using Dart defines.

### Configuration Parameters
The build process uses specific environment variables to configure the app for production.

| Parameter | Value/Source | Description |
|---|---|---|
| `SERVER_URL` | `https://fieldlog.thefieldco.com` | Primary FieldLog API endpoint |
| `POWERSYNC_URL` | `https://fieldlog.thefieldco.com/powersync` | PowerSync service endpoint |
| `fdroid` | `true` | Android project argument to trigger F-Droid specific logic |
| `GLITCHTIP_DSN` | (Omitted) | Must not be passed in F-Droid builds |

Sources: [README.md:61-68](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L61-L68), [README.md:76-81](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L76-L81)

## Reproducible Build Workflow

The pipeline is designed for reproducibility. F-Droid builds a version of the app from source and compares the resulting APK byte-for-byte with the APKs attached to the corresponding GitHub release. If the bytes match (excluding the signature), F-Droid publishes the APK using the project's release key rather than its own internal key.

```mermaid
flowchart TD
    Tag[Push v* Tag] --> GHA[GitHub Actions]
    GHA --> Build[Build APKs in F-Droid Build Image]
    Build --> Sign[Sign with Release Key]
    Sign --> Release[GitHub Release Created]
    FDroid[F-Droid Server] -.-> Fetch[Fetch Source Tag]
    Fetch --> FDBuild[Build Unsigned APK]
    FDBuild --> Compare{Compare with GitHub APK?}
    Compare -- Match --> Publish[Publish with Release Key]
    Compare -- Mismatch --> Skip[Skip Version]
</scheme>
```
The diagram shows how GitHub Actions and F-Droid infrastructure interact to ensure artifact integrity.
Sources: [README.md:46-52](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L46-L52), [README.md:83-88](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L83-L88)

## Versioning and ABI Splits

F-Droid produces one APK per Application Binary Interface (ABI). To support this, the versioning scheme incorporates the base build number from `pubspec.yaml` and an ABI-specific suffix.

### Version Code Calculation
The version code is calculated as: `(Build Number * 10) + Suffix`.

*   **armeabi-v7a**: Suffix 1
*   **arm64-v8a**: Suffix 2
*   **x86_64**: Suffix 3
*   **Google Play Bundle**: Suffix 4 (Ensures Play Store always offers an upgrade path)

Sources: [README.md:66-70](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L66-L70), [README.md:112-115](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L112-L115), [pubspec.yaml:5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L5)

## Metadata and Listings

F-Droid manages its store presence using metadata files stored in the `fastlane/metadata/android/en-US/` directory.

### Metadata Components
*   **Changelogs**: Files named after the specific version code (e.g., `31.txt`, `32.txt`, `33.txt`) located in the `changelogs/` subdirectory.
*   **Descriptions**: Short and full descriptions are maintained separately from the Google Play metadata.
*   **Application ID**: The app uses `com.thefieldco.fieldlog`.

Sources: [README.md:70-71](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L70-L71), [README.md:78-81](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L78-L81), [fastlane/metadata/android/en-US/short_description.txt:1](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/short_description.txt#L1), [fastlane/metadata/android/en-US/changelogs/31.txt:1](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/changelogs/31.txt#L1)

## Build Command

The standard command to generate an unsigned APK for F-Droid submission is as follows:

```bash
flutter build apk --release \
  --android-project-arg=fdroid=true \
  --dart-define=SERVER_URL=https://fieldlog.thefieldco.com \
  --dart-define=POWERSYNC_URL=https://fieldlog.thefieldco.com/powersync
```
Sources: [README.md:76-81](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L76-L81)

## Summary

The F-Droid Publishing Pipeline leverages reproducible builds to bridge the gap between GitHub releases and the F-Droid store. By utilizing public configurations and a structured versioning system based on ABI splits, the project maintains a secure and verifiable distribution channel for users who prefer open-source repositories. Consistent metadata management via Fastlane structures ensures that users receive accurate updates across all platforms.

### Google Play Store Deployment

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [android/app/src/main/AndroidManifest.xml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
</details>

# Google Play Store Deployment

The Google Play Store deployment process handles the packaging, signing, and submission of the FieldLog mobile application to Google's distribution platform. This system ensures that Android App Bundles (AAB) are correctly signed with upload keys and maintain versioning compatibility with other distribution methods like F-Droid.

FieldLog utilizes GitHub Actions to automate the build process. When a user pushes a version tag, the system generates a signed bundle that is then uploaded to the Play Console for review and release.

Sources: [README.md:1-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L1-L5), [README.md:104-118](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L104-L118)

## Build and Versioning Logic

FieldLog maintains a specific versioning scheme to allow interoperability between Play Store, F-Droid, and GitHub release builds. Version codes are derived from the `pubspec.yaml` build number to ensure the Play Store version is always considered the "newest" by the Android OS, enabling seamless updates.

The following flowchart illustrates how the version code is calculated based on the target distribution channel:

```mermaid
flowchart TD
    BuildNum[pubspec.yaml build number] --> Mul[Multiply by 10]
    Mul --> Channel{Channel?}
    Channel -- F-Droid/GitHub --> ABI[Add ABI code: 1, 2, or 3]
    Channel -- Google Play --> PlayCode[Add 4]
    Channel -- Branch Build --> BranchCode[Add 5]
    
    ABI --> FinalFD[Final Version Code]
    PlayCode --> FinalPlay[Final Version Code]
    BranchCode --> FinalBranch[Final Version Code]
```
The version code for Google Play is calculated as `(build number * 10) + 4`. This makes it higher than F-Droid or GitHub APKs of the same version, allowing Play Store installs to overwrite existing side-loaded versions.

Sources: [README.md:55-58](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L55-L58), [README.md:113-116](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L113-L116), [pubspec.yaml:5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L5)

## Code Signing Requirements

Deployment to Google Play requires a two-tier signing architecture. You sign the Android App Bundle with an **upload key** before transmission. Google then signs the delivered APKs with the **app signing key** managed by Play App Signing.

### Keystore Configuration
The project uses GitHub Actions secrets to manage sensitive signing credentials. For successful deployment, the following secrets must be configured in the repository:

| Secret Name | Description |
|---|---|
| `UPLOAD_KEYSTORE_BASE64` | The Base64 encoded `.jks` upload keystore file |
| `UPLOAD_KEYSTORE_PASSWORD` | Password for the keystore file |
| `UPLOAD_KEY_ALIAS` | Alias for the upload key (typically `upload`) |
| `UPLOAD_KEY_PASSWORD` | Password for the specific key alias |

Sources: [README.md:104-107](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L104-L107), [README.md:120-123](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L120-L123)

### Build Workflow Execution
The deployment process is triggered by Git tags.

```mermaid
sequenceDiagram
    participant Dev as Developer
    participant GH as GitHub Actions
    participant PC as Play Console
    
    Dev->>GH: Push v* tag
    Note over GH: release-play.yml starts
    GH->>GH: Validate tag matches pubspec.yaml
    GH->>GH: Build signed AAB (upload key)
    GH->>GH: Verify version code & signature
    GH-->>Dev: Bundle available as Artifact (90 days)
    Dev->>PC: Manual Upload to Play Console
```
Sources: [README.md:125-128](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L125-L128)

## Store Listing and Metadata

The Google Play Store listing requires specific text and graphical assets maintained in the `play-store/` directory.

### Listing Assets
*   **App Name:** FieldLog (Max 30 characters).
*   **Short Description:** Offline-first field data collection for research and conservation teams.
*   **App Category:** Productivity.
*   **Permissions:** The app requests `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, and `RECORD_AUDIO`.

Sources: [play-store/listing.md:13-20](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L13-L20), [android/app/src/main/AndroidManifest.xml:2-4](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/android/app/src/main/AndroidManifest.xml#L2-L4)

### Graphical Requirements
| Asset | File | Requirement |
|---|---|---|
| App Icon | `icon.png` | 512 × 512, 32-bit PNG |
| Feature Graphic | `feature-graphic.png` | 1024 × 500, PNG |
| Screenshots | `1.png` - `7.png` | 1116 × 2231 (2:1 limit), no alpha |

Sources: [play-store/listing.md:65-74](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L65-L74)

## Data Safety and Privacy

As part of the Play Store submission, the Data Safety section must accurately reflect how the app handles user information. FieldLog processes data ephemerally and does not share data with third parties.

| Data Type | Purpose | Collection Type |
|---|---|---|
| User IDs | Account management | Required |
| Precise Location | App functionality | Optional |
| Photos | App functionality | Optional |
| User Content | Form/Tally submissions | Required |

All data is encrypted in transit via HTTPS. The application ID is established as `com.thefieldco.fieldlog`.

Sources: [play-store/data-safety.md:12-40](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L12-L40), [README.md:79](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L79)

## Summary

Google Play Store deployment for FieldLog is a structured process involving automated GitHub Action builds, specific versioning offsets to maintain compatibility across channels, and a dual-key signing strategy. Developers must ensure that version tags match the `pubspec.yaml` configuration and that all required `UPLOAD_KEY` secrets are present in the GitHub environment before attempting a release.

Sources: [README.md:113-130](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L113-L130)

### iOS Build and Configuration

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [ios/Runner/AppDelegate.swift](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift)
- [pubspec.yaml](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml)
- [ios/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json)
- [ios/Runner/Assets.xcassets/LaunchImage.imageset/Contents.json](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/Assets.xcassets/LaunchImage.imageset/Contents.json)
- [ios/Runner/Assets.xcassets/LaunchBackground.imageset/Contents.json](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/Assets.xcassets/LaunchBackground.imageset/Contents.json)
- [ios/RunnerTests/RunnerTests.swift](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/RunnerTests/RunnerTests.swift)
</details>

# iOS Build and Configuration

FieldLog Mobile is a Flutter-based application that requires specific configurations for the iOS platform to enable offline-first data collection and location tracking. The iOS build process relies on Xcode on macOS and integrates native Swift code to bridge Flutter with iOS-specific services like Core Location and URL handling.

The project uses a standard Flutter structure where the `ios/` directory contains the Xcode workspace and native implementation details. Key functionalities such as location permissions and deep link handling are implemented in the native `AppDelegate.swift` and exposed to the Flutter layer via `MethodChannel`.

Sources: [README.md:1-12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L1-L12), [ios/Runner/AppDelegate.swift:1-10](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L1-L10)

## Development Requirements

To build and run the iOS application, you must meet the following software requirements:

*   **macOS**: Required for running Xcode.
*   **Xcode**: Necessary for building the iOS runner.
*   **Flutter SDK**: Version 3.38.7 (as used in CI).
*   **CocoaPods**: Required for managing Flutter plugin dependencies.

Sources: [README.md:8-12](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L8-L12)

## Native Application Architecture

The iOS entry point is defined in `ios/Runner/AppDelegate.swift`. It initializes the Flutter engine and sets up communication channels for native hardware features.

### Platform Channels
The application establishes two primary `FlutterMethodChannel` instances to communicate between the Dart code and the iOS host:

1.  **com.fieldlog/location**: Manages geolocation services, permission checks, and current position requests.
2.  **com.fieldlog/links**: Handles opening external HTTPS URLs via `UIApplication.shared.open`.

### Location Bridge
The `FieldLogLocationBridge` class implements `CLLocationManagerDelegate` to manage iOS location lifecycle events. It handles permission statuses ranging from `notDetermined` to `authorizedWhenInUse`.

```mermaid
flowchart TD
    Flutter[Flutter Dart Code] -- MethodCall --> AppDelegate
    AppDelegate -- Dispatch --> Bridge[FieldLogLocationBridge]
    Bridge -- Request --> CoreLoc[iOS Core Location]
    CoreLoc -- Delegate Callback --> Bridge
    Bridge -- Result --> Flutter
```
This diagram shows the flow of a location request from the Flutter framework through the Swift bridge to the native iOS Core Location framework.

Sources: [ios/Runner/AppDelegate.swift:14-65](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L14-L65)

## Build Configuration and Environment

The application configuration is managed via a `.env.json` file, which is passed during the build process using the `--dart-define-from-file` flag.

### Environment Variables
| Variable | Purpose |
| :--- | :--- |
| `SERVER_URL` | The endpoint for the FieldLog API. |
| `POWERSYNC_URL` | The endpoint for the PowerSync synchronization service. |

You must create this file locally from `.env.json.example` before building. For iOS specifically, the project is opened via `ios/Runner.xcworkspace`.

Sources: [README.md:16-24](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L16-L24)

### App Versioning
The versioning for the iOS build is defined in the root `pubspec.yaml` file.
*   **Version**: 1.0.6
*   **Build Number**: 7

Sources: [pubspec.yaml:5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/pubspec.yaml#L5)

## Asset Management

iOS assets are managed within `ios/Runner/Assets.xcassets`. This includes the application icon, launch images, and launch backgrounds.

### App Icons
The application provides icons for multiple idioms (iPhone, iPad, ios-marketing) and scales (1x, 2x, 3x). The marketing icon is a single 1024x1024 image.

| Idiom | Sizes |
| :--- | :--- |
| iPhone | 20x20, 29x29, 40x40, 57x57, 60x60 |
| iPad | 20x20, 29x29, 40x40, 50x50, 72x72, 76x76, 83.5x83.5 |
| iOS Marketing | 1024x1024 |

Sources: [ios/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json:1-1](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json#L1)

### Launch Screen
The launch screen consists of a `LaunchImage` and a `LaunchBackground`. These are configured to be "universal" to support all iOS device types. The background image is specifically named `background.png`.

Sources: [ios/Runner/Assets.xcassets/LaunchImage.imageset/Contents.json:1-25](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/Assets.xcassets/LaunchImage.imageset/Contents.json#L1-L25), [ios/Runner/Assets.xcassets/LaunchBackground.imageset/Contents.json:1-21](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/Assets.xcassets/LaunchBackground.imageset/Contents.json#L1-L21)

## Location Service Logic

The native implementation enforces strict checks before providing location data to the Flutter application.

```mermaid
sequenceDiagram
    participant F as Flutter
    participant B as LocationBridge
    participant M as CLLocationManager
    F->>B: getCurrentPosition()
    B->>B: Check Services Enabled
    B->>B: Check Permission (granted?)
    alt Not Granted
        B-->>F: Error (PERMISSION_DENIED)
    else Granted
        B->>M: requestLocation()
        M-->>B: didUpdateLocations
        B-->>F: Map(lat, lon, accuracy)
    end
```
The sequence shows the validation steps required before the `CLLocationManager` is invoked. The bridge includes a 10-second timeout mechanism to handle cases where a location fix is unavailable.

Sources: [ios/Runner/AppDelegate.swift:94-118](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/Runner/AppDelegate.swift#L94-L118)

## Testing

Native iOS tests are located in the `ios/RunnerTests/` directory. The `RunnerTests.swift` file uses the `XCTest` framework. Currently, it contains a placeholder `testExample()` for future native logic validation.

Sources: [ios/RunnerTests/RunnerTests.swift:1-13](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/ios/RunnerTests/RunnerTests.swift#L1-L13)

## Summary

The iOS build for FieldLog Mobile integrates Flutter with native Swift code to handle critical field data collection features. By leveraging `MethodChannel` in `AppDelegate.swift`, the app coordinates with Core Location for precise data stamping and manages external link navigation. Standard iOS asset catalogs ensure the app meets visual requirements for different device scales and idioms.


## Extensibility and Customization

### Store Metadata Management

<details>
<summary>Relevant source files</summary>

The following files were used as context for generating this wiki page:

- [play-store/listing.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md)
- [fastlane/metadata/android/en-US/changelogs/1.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/changelogs/1.txt)
- [fastlane/metadata/android/en-US/short_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/short_description.txt)
- [play-store/data-safety.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md)
- [README.md](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md)
- [fastlane/metadata/android/en-US/full_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt)
</details>

# Store Metadata Management

Store Metadata Management encompasses the documentation, assets, and configuration required to publish the FieldLog mobile application to the Google Play Store and F-Droid. This system ensures that application descriptions, privacy policies, and data safety disclosures remain consistent across different distribution platforms.

The project maintains platform-specific metadata in two primary locations: the `play-store/` directory for Google Play Console and `fastlane/metadata/android/en-US/` for F-Droid. Maintaining synchronization between these directories is essential when application features change.
Sources: [play-store/listing.md:1-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L1-L5), [README.md:143-144](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L143-L144)

## Metadata Distribution Architecture

Metadata is categorized by the distribution channel. While Google Play uses manual entry or specific directory structures, F-Droid specifically reads its metadata from the Fastlane directory structure.

```mermaid
flowchart TD
    ProjectRoot[Project Root] --> PlayStoreDir[play-store/]
    ProjectRoot --> FastlaneDir[fastlane/metadata/android/en-US/]
    
    PlayStoreDir --> PlayListing[listing.md]
    PlayStoreDir --> DataSafety[data-safety.md]
    
    FastlaneDir --> Changelogs[changelogs/*.txt]
    FastlaneDir --> FShort[short_description.txt]
    FastlaneDir --> FFull[full_description.txt]
    
    PlayListing -.-> |Sync Required| FFull
```
The diagram shows the parallel structure between Google Play and F-Droid metadata storage.
Sources: [play-store/listing.md:1-5](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L1-L5), [README.md:143-144](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L143-L144)

## Play Store Listing Configuration

The Google Play Store listing includes specific text constraints and categorization settings defined in `play-store/listing.md`.

### Application Text Assets
| Asset Type | Content / Requirement | Max Length |
|---|---|---|
| App Name | FieldLog | 30 chars |
| Short Description | Offline-first field data collection for research and conservation teams | 80 chars |
| Full Description | Detailed overview of offline capabilities, forms, tally counts, and location features | 4000 chars |
| What's New | Initial release summary | 500 chars |

Sources: [play-store/listing.md:10-46](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L10-L46)

### Categorization and Store Presence
| Setting | Value |
|---|---|
| Category | Productivity |
| Tags | Productivity, Tools, Science |
| Contact Email | engineering@thefieldco.com |
| Website | https://thefieldco.com |
| Privacy Policy | https://fieldlog.thefieldco.com/privacy |

Sources: [play-store/listing.md:50-60](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L50-L60)

## Data Safety and Privacy Disclosures

The project maintains detailed records of data collection practices to comply with Google Play's Data Safety requirements. FieldLog declares that all data is encrypted in transit and no data is shared with third parties.

### Data Collection Mapping
| Data Type | Collection Condition | Destination |
|---|---|---|
| Credentials | Sign in | FieldLog API (`/api/token/`) |
| Username | Every submission | FieldLog API |
| Form Answers | On submit (syncs when online) | FieldLog API via PowerSync |
| Photos | Sessions with photo fields | FieldLog file storage |
| Location | Sessions with tracking enabled | Embedded in submission |

Sources: [play-store/data-safety.md:8-16](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L8-L16)

### Security and User Control
The app supports account deletion requests via a dedicated URL. Users can also request specific data deletion by emailing the engineering team.
Sources: [play-store/data-safety.md:27-33](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/data-safety.md#L27-L33)

## F-Droid Metadata and Versioning

F-Droid builds rely on the Fastlane metadata structure. Changelogs for F-Droid are organized by version code.

### Version Code Calculation
Versioning follows a specific formula to ensure compatibility and update priority:
- **F-Droid/GitHub APKs**: `pubspec.yaml build number × 10 + ABI`
  - ABI codes: `armeabi-v7a: 1`, `arm64-v8a: 2`, `x86_64: 3`
- **Google Play Bundle**: `pubspec.yaml build number × 10 + 4`
- **Branch Builds**: `build number × 10 + 5`

This scheme ensures that Google Play installs can update over F-Droid installs, and branch builds can update over store builds.
Sources: [README.md:83-88](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L83-L88), [README.md:139-141](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L139-L141), [README.md:104-106](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/README.md#L104-L106)

### F-Droid Metadata Files
| File Path | Purpose |
|---|---|
| `changelogs/[versioncode].txt` | Release-specific notes (e.g., `1.txt`, `41.txt`) |
| `short_description.txt` | Brief 80-character summary |
| `full_description.txt` | Detailed app overview and account requirements |

Sources: [fastlane/metadata/android/en-US/changelogs/1.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/changelogs/1.txt), [fastlane/metadata/android/en-US/short_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/short_description.txt), [fastlane/metadata/android/en-US/full_description.txt](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/fastlane/metadata/android/en-US/full_description.txt)

## Visual Assets Management

The project defines strict requirements for graphical assets used in store listings to ensure professional presentation and compliance with store rules.

```mermaid
graph TD
    AppIcon[icon.png] -->|512x512 PNG| PlayStore
    FeatureGraphic[feature-graphic.png] -->|1024x500 PNG| PlayStore
    Screenshots[screenshots/1-7.png] -->|1116x2231| PlayStore
    
    Screenshots --> S1[Sign-in]
    Screenshots --> S2[Home w/ Online Badge]
    Screenshots --> S3[Tally Board]
    Screenshots --> S4[Form Page 1]
    Screenshots --> S5[Form Page 2]
    Screenshots --> S6[Patrol Report]
    Screenshots --> S7[Offline Status]
```
The diagram outlines the required visual assets and the specific sequence for screenshots.
Sources: [play-store/listing.md:64-88](https://github.com/The-Field-Company/fieldlog-mobile/blob/e06a5d70585b5af098fad5a96fa4be37794f34ac/play-store/listing.md#L64-L88)

## Summary

Store Metadata Management for FieldLog centralizes the administrative and descriptive requirements for mobile distribution. By maintaining synchronized documentation between the `play-store/` and `fastlane/` directories, the project ensures that users receive accurate information regarding the app's offline-first capabilities, privacy standards, and version history across all supported Android platforms.
