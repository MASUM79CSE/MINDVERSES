# Launch Screen Assets

The launch screen uses the MINDVERSE logo mark on a solid background.

- `LaunchImage.png` (1x), `LaunchImage@2x.png` (2x), and `LaunchImage@3x.png` (3x) are transparent
  circular crops of the app icon.
- `LaunchBackground.colorset` provides the light and dark background colors.
- The storyboard centers the logo with Auto Layout.

To regenerate the logo, resize a transparent circular crop of the 1024×1024 app icon to 168, 336,
and 504 pixels and replace the three PNG files. Keep the 1:1 aspect ratio.

You can also replace these assets in Xcode: open `ios/Runner.xcworkspace`, select
`Runner/Assets.xcassets`, and drop in new images.
