# Jill's Place Cascais Mobile Application Design Showcase


https://github.com/user-attachments/assets/b0590a7f-d545-46f8-b333-2b8cd7dfb4ea



This repository contains a premium, high-fidelity UI/UX design showcase for the Jill's Place Cascais mobile application. Built using modern iOS development paradigms and advanced SwiftUI features, the application demonstrates a cohesive, tactile, and highly interactive interface. 

The application utilizes a sophisticated color scheme tailored to the Cascais coast: Deep Navy for professional presence, Warm Cream and Coast Teal for accessibility, and a single vivid Electric Blue accent.

---

## Technical Architecture & Core Implementations

The codebase is organized into modular SwiftUI files implementing native Apple design principles:

### 1. Vector Identity rendering (AppIconView)
* Implements the brand's logo as a pure vector drawing inside a custom SwiftUI path layout.
* Combines a tapered lighthouse shape (representing guiding education and coastal proximity), radial light beam paths, and a central heart enclosing a child's handprint.
* Avoids any non-native bitmap assets to ensure infinite scalability and perfect rendering fidelity.

### 2. Cascading Morph Animation (SplashScreenView)
* Simulates a launch sequence inspired by traditional Portuguese Azulejos.
* Arranges nine stylized geometry tile subviews in a grid using spring dynamics.
* Morphs the grid tiles together using SwiftUI's matched geometry effect to form the unified central App Icon, followed by a soft, blurred fade-in of the school's typography.

### 3. Contextual Navigation & Layout (SidebarView & DailyPulseView)
* **Sidebar Menu**: Employs spring-based slide animations containing touchable glass cards representing dashboard sections (My Child, Appointments, Gallery, Progress, Billing, Messages).
* **Daily Pulse**: Acts as the main landing dashboard.
* **Contextual Status Bar**: Inspired by Apple's Dynamic Island, displaying attendance details, room assignment, temperature telemetry, and checked-in beacon status. Tap-to-expand allows quick administrative actions.
* **Hero Insight Carousel**: Features responsive cards (Appointments, Daily Menu, Playtime Photo) that expand using localized matched geometry transitions.
* **Bottom Sheet Drawer**: Utilizes modern presentation detents (.fraction, .medium, .large) for overlaying quick presence simulators and checklist milestones.

### 4. Interactive Booking & Photo Morphing (AppointmentsView)
* Facilitates meeting coordination with lead teachers.
* Standardizes interactive calendar sheets and time slots that respond to 3D rotation effects during physical touch.
* **Profile Morphing**: Coordinates a dual-node matched geometry animation that merges the parent and teacher profile pictures into a singular verified circle badge when a booking is confirmed.

### 5. Communication & Map Integration (ChatAnnouncementsView)
* Houses the thread-level message queue utilizing ScrollViewReader to focus on recent events.
* **School Trip Card**: Integrates a MapView showing the trip coordinates in Cascais, a parental consent PDF document check, and inline direct message links.

### 6. Billing Portal & Apple Pay (FinancialPortalView)
* Utilizes depth-of-field Canvas layers with Gaussian blurs for the outstanding balance card.
* Displays invoices in a masonry-style gallery:
  * Paid invoices are rendered with a soft green glow effect.
  * Due invoices highlight an Electric Blue payment button containing continuous scale-pulsing animations that initiate an Apple Pay biometric scanning panel.

### 7. Child Telemetry & Swift Charts (ChildDashboardView)
* **Live Video Player**: Renders a loop of kindergarten activities using the native AVPlayer and VideoPlayer APIs, covered by custom camera scanning frames and mute switches.
* **Developmental Charts**: Replaces standard tables with responsive Swift Charts to present Social Integration (Area/Line marks) and Bilingual Adaptability (stacked Bar marks).

### 8. Biometric Security verification (SecurityGateView)
* Simulates physical entry flow.
* Renders a custom Canvas generating circular NFC waves.
* Integrates a FaceID scanner that runs laser sweep animations and morphs the state into a tactile Checked-In green stamp with a bounce pulse.

---

## Built-In Showcase Hub

A floating sparkle icon launches the Showcase Controller, letting reviewers instantly re-trigger the Portuguese splash screen sequence or summon the NFC security gate pass to observe interactive transitions.

---

## App Interface Showcase

Below is the video recording capturing the preloader splash sequence, the Azulejos transition, and the main dashboard navigation:

<video src="https://raw.githubusercontent.com/Dpehect/Jill-s-Place-Cascais-Mobile-App/main/showcase.mp4" width="100%" controls autoplay loop muted></video>

---

## Requirements and Installation

1. Operating System: macOS 13 or later.
2. IDE: Xcode 15 or later.
3. Target Platforms: iOS 16.0 or later.

### Steps to Run:
1. Open the file `Jill's Place Cascais.xcodeproj` in Xcode.
2. Select an iOS Simulator device (e.g., iPhone 15 or 16).
3. Press `Command + R` to compile, install, and execute the showcase app.


---

## Developed By

This repository is officially developed and verified by [Softbridge Solutions](https://softbridge-solutions-main-web-app-iota.vercel.app), an AI-first technology company founded in Adana, Türkiye.
