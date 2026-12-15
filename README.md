# Laboratory Activity 3A – Flutter Profile and Newsfeed App

## Project Description

This Facebook-inspired Flutter application demonstrates reusable widgets, screen navigation, profile layout, and displaying sample social-media content. It builds on the earlier newsfeed and notification screens by adding a Profile screen with Posts, About, and Photos tabs.

## Technologies Used

- Flutter and Dart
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
│   ├── newsfeed_screen.dart
│   ├── notification_screen.dart
│   └── profile_screen.dart
└── widgets/
    ├── custom_button.dart
    ├── custom_info.dart
    ├── custom_text.dart
    └── post_card.dart

assets/
├── icons/
└── images/
```

## Part A – Profile Screen and File Organization

Two files were added: `profile_screen.dart` for the profile layout and `custom_button.dart` for reusable profile action buttons. The files `newsfeed_card.dart` and `notification.dart` were renamed to `post_card.dart` and `custom_info.dart`. Their imports were updated to use the new file names. The Profile item in the bottom navigation opens `ProfileScreen`.

The Profile screen contains a cover photo, profile picture, profile name, follower and following counts, Follow and Message buttons, and a TabBar with Posts, About, and Photos.

## Part B – Enhancements

1. **Profile name and images:** The profile displays the name Roseann Mae Vista. Newsfeed posts and notifications support local asset images and network images. Empty image values display a person or image placeholder, and `errorBuilder` handles images that cannot be loaded.
2. **Followers and following:** The profile displays 1,250 followers and 580 following. The Follow button changes to Following and updates the follower count when tapped.
3. **Profile posts:** The Posts tab reuses the `NewsFeedCard` widget from `post_card.dart` to display posts on the profile.
4. **About tab:** The About tab uses rows with icons and text to show education, location, interests, and a short introduction.
5. **Photos tab:** The Photos tab uses `GridView.count` to arrange local and network photos in a three-column grid.

## Lab Discussion

The widgets were integrated into the Profile screen by importing and reusing the existing `NewsFeedCard` widget, while `CustomButton` was used for the Follow and Message actions. The TabBar and TabBarView organize the Posts, About, and Photos content within one screen. The Photos tab uses GridView to display images in a consistent grid layout.

One challenge was making the image widgets work with both asset paths and network URLs. This was addressed by checking whether each value is empty and choosing `Image.asset` or `Image.network` accordingly. A placeholder is shown when no image is provided, and an error builder handles missing files or failed network requests. Another challenge was reusing the post widget without duplicating its layout; importing `post_card.dart` allowed the same card design to appear in both the newsfeed and profile.

Separating the screens and reusable widgets into their own files made the project easier to maintain and helped avoid repeating code.

## How to Run

1. Open the `vista_mobprog` folder in Visual Studio Code.
2. Open the terminal and run `flutter pub get`.
3. Run the app using `flutter run` (or select the available device in VS Code).

## Submission

GitHub repository: https://github.com/vista-roseann/vista_mobprog
