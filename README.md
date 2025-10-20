Profile Explorer Flutter App

A production-quality Flutter application that demonstrates modern app development practices, including Clean Architecture, Riverpod state management, and a polished, animated UI.

The app fetches user profiles from the RandomUser API, displays them in a grid, and allows users to like/unlike profiles, with state synchronized across all screens.

📸 Screenshots

link: https://drive.google.com/drive/folders/17AVowAKhkH1X_aBcx9cgmTxl-MloPX9D?usp=sharing

Home Screen

Detail Screen (Dark)

Detail Screen (Light)







Note: I've used placeholders for the image links. You can replace these with your own screenshots after uploading them.

✨ Features

Clean Architecture: The codebase is separated into Data, Domain, and Presentation layers for scalability and maintainability.

Riverpod State Management: A single source of truth for all application state, ensuring data is always synchronized.

Dynamic Theming: Automatically adapts to the device's system-wide light or dark mode.

Hero Animation: Smooth, shared-element transitions for images between the home and detail screens.

Heart Pop Animation: A satisfying "pop" animation provides delightful feedback when liking a profile.

Pull-to-Refresh: Users can refresh the user list with a simple pull gesture on the home screen.

Filter by City: Allows users to filter the profile list by their city.

API Integration: Fetches data from the randomuser.me REST API.

Release Ready: Includes necessary permissions for a production Android build.

🛠️ Built With

Flutter - The UI toolkit for building natively compiled applications for mobile, web, and desktop from a single codebase.

Dart - The programming language used by Flutter.

Riverpod - A reactive state management library.

Dartz - For functional programming and elegant error handling.

Equatable - For simple value-based object comparison.

HTTP - For making API requests.