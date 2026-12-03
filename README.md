<<<<<<< HEAD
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


=======
# Lab 1A Boilerplate: File Structuring | Design Pattern

Starter code for Laboratory Activity 1A. Copy these files into your
Flutter project (folder `surname_mobprog`), replacing `surname` with
your own surname.

## Files

- `pubspec.yaml` - project name, flutter_screenutil 5.9.3, provider 6.1.5.
- `lib/main.dart` - app entry: ScreenUtilInit (360x690), MaterialApp,
  routes `/home` and `/newsfeed`.
- `lib/constants.dart` - colors used in many places (Facebook blue).
- `lib/screens/home_screen.dart` - "facebook" app bar, bottom navigation
  (Home, Notifications).
- `lib/screens/newsfeed_screen.dart` - the list of two posts, and the
  `Post` model.
- `lib/widgets/custom_text.dart` - reusable text widget (DRY).
- `lib/widgets/newsfeed_card.dart` - one post card: avatar, name, date,
  post text, optional image, like/comment/share, "Write a comment...".

## Your TODOs

1. In `pubspec.yaml`, replace `surname` with your own surname.
2. In `newsfeed_screen.dart`, Post 1 is YOUR post: replace 'Your Name'
   with your own name and write your own post text. Post 2 is by a
   CLASSMATE you pick: replace "Classmate's Name" with their name.
3. An image file named `post_image.png` is already in `assets/images/`
   (a placeholder). Replace it with your own image, or change the
   `imageAsset` path to your own image. If the file is missing, the card
   shows a grey placeholder instead of crashing.
   Fonts are optional: the font lines in `pubspec.yaml` are commented out.
   Add your font files to `assets/fonts/` and uncomment them to use them.
4. Do the three enhancements (image widget, avatar, widget-based
   like/comment buttons). Each one is marked with a TODO in the code.

## Run it

```
flutter pub get
flutter run
```

## Submit

Follow the Requirements for Submission in the activity file: the
discussion answer in README.md, screenshots before and after the
enhancement, and the link to your GitHub project repository.
>>>>>>> 33c34f8783092bc81f150fa8722d27233ba11ca7
