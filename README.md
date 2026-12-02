# Lab Activity 1A – Flutter Newsfeed App

## Project Description

This project is a simple Facebook-inspired newsfeed application developed using Flutter. It demonstrates proper file structuring, reusable widgets, screen navigation, and basic user interactions.

## Technologies Used

- Flutter
- Dart
- Provider 6.1.5
- Flutter ScreenUtil 5.9.3
- Visual Studio Code

## Project Structure

```text
lib/
├── constants.dart
├── main.dart
├── screens/
│   ├── home_screen.dart
│   └── newsfeed_screen.dart
└── widgets/
    ├── custom_text.dart
    └── newsfeed_card.dart

assets/
└── images/
```

## Part A – File Structuring and Design Pattern

The application is organized into separate folders for screens and reusable widgets.

- `main.dart` initializes the application, configures ScreenUtil, and defines the navigation routes.
- `constants.dart` contains reusable colors used throughout the application.
- `home_screen.dart` contains the home screen layout and bottom navigation.
- `newsfeed_screen.dart` displays the list of posts.
- `custom_text.dart` provides a reusable text widget.
- `newsfeed_card.dart` contains the layout of an individual newsfeed post.

This structure makes the code easier to organize, maintain, and reuse.

## Part B – Newsfeed Enhancements

The newsfeed contains two sample posts: my own post and a classmate's post. Each post displays the author's name, date, text, profile picture, and post image.

### 1. Image Widget

The `Image.asset()` widget is used to display images stored in the project's assets folder.

The image is displayed only when the `imageAsset` property is not null:

```dart
if (widget.imageAsset != null) ...[
  Image.asset(
    widget.imageAsset!,
    width: double.infinity,
    fit: BoxFit.cover,
  ),
],
```

This conditional statement checks whether the post has an assigned image path. If an image path is provided, the image is displayed. Otherwise, the image widget is not rendered.

An `errorBuilder` is also used to display a placeholder if the image file cannot be loaded.

### 2. Profile Picture

The `CircleAvatar` widget is used to display the profile picture of each post's author.

The `avatarAsset` property allows each post to have a different profile picture. If no profile image is provided, a default person icon is displayed.

### 3. Widget-Based Like and Comment Buttons

The Like, Comment, and Share actions are implemented using a reusable `_ActionButton` widget.

- **Like:** Increases the post's like count when tapped.
- **Comment:** Focuses the comment input field.
- **Share:** Displays the share button as part of the newsfeed layout.

The comment input field also allows users to submit a comment. When a non-empty comment is submitted, the comment count increases and the input field is cleared.

## How to Run the Project

1. Open the project folder in Visual Studio Code.
2. Open the terminal.
3. Run the following command:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## Submission

**GitHub Repository:** (https://github.com/vista-roseann/vista_mobprog)


