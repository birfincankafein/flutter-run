# Flutter Multi-Device Runner

A powerful Python script to run Flutter applications on multiple devices simultaneously with flexible filtering options. Perfect for testing your app across different platforms and device types.

## Features

- 🚀 Run on multiple devices in parallel
- 📱 Support for Android and iOS devices
- 🔍 Filter by device type (physical devices, emulators/simulators)
- 🎨 Support for debug and release flavors
- ⚡ Error handling - failures on one device don't stop others
- 🚫 Automatically excludes wireless devices (as per Flutter best practices)

## Installation

1. Make the script executable:
```bash
chmod +x flutter-run
```

2. (Optional) Add to your PATH for global access:
```bash
# Add to ~/.zshrc or ~/.bashrc
export PATH="$PATH:/path/flutter-run"
```

## Usage

### Basic Syntax

```bash
flutter-run [OPTIONS]
```

### Options

| Option | Description |
|--------|-------------|
| `-a`, `--android` | Include Android devices |
| `-i`, `--ios` | Include iOS devices |
| `-e`, `--emulators` | Run only on emulators/simulators |
| `-p`, `--physical` | Run only on physical devices |
| `-all`, `--all-devices` | Include both physical devices and emulators |
| `-r`, `--release` | Use release flavor |
| `-d`, `--debug` | Use debug flavor (default) |
| `--extra-args` | Extra arguments to pass to `flutter run` |

### Examples

#### Run on iOS simulators and Android emulators (debug)
```bash
flutter-run -a -i -e
```

#### Run on all iOS and Android devices (debug)
```bash
flutter-run -a -i -all
```

#### Run on all iOS and Android devices (release)
```bash
flutter-run -a -i -r -all
```

#### Run on Android physical devices only (debug)
```bash
flutter-run -a -p
```

#### Run on iOS simulators only (debug)
```bash
flutter-run -i -e
```

#### Run on all Android devices (both physical and emulators)
```bash
flutter-run -a -all
```

#### Run with custom Flutter arguments
```bash
flutter-run -a -i --extra-args --verbose --no-sound-null-safety
```

Note: All arguments after `--extra-args` are passed directly to `flutter run`.

## Behavior Details

### Device Filtering

- **Wireless devices are automatically excluded** - The script ignores wireless devices to ensure stable connections
- **Platform filtering**: Use `-a` for Android, `-i` for iOS, or both
- **Device type filtering**: 
  - `-e`: Only emulators/simulators
  - `-p`: Only physical devices
  - `-all`: Both types (when combined with `-e` or `-p`, it overrides them)
  - Default (no `-e` or `-p`): Includes both types

### Flavor Selection

- **Default**: Debug flavor (`-d` is optional)
- **Release**: Use `-r` flag
- The flavor applies to all selected devices

### Error Handling

- If a device fails to run, the script continues with the remaining devices
- A summary is shown at the end with success/failure status for each device
- Exit code is non-zero if any device failed

## Requirements

- Python 3.6 or higher
- Flutter SDK installed and in PATH
- At least one connected device or emulator

## How It Works

1. The script runs `flutter devices` to discover connected devices
2. Filters devices based on your criteria (platform, type, etc.)
3. Runs `flutter run` on each matching device sequentially
4. Displays real-time output from each device run
5. Provides a summary of successes and failures

## Troubleshooting

### No devices found
- Ensure devices are connected and recognized by `flutter devices`
- Check that ADB (for Android) or Xcode (for iOS) is properly configured
- Verify device USB debugging is enabled (Android)

### Script not executable
```bash
chmod +x flutter-run
```

### Permission denied
If you get permission errors, ensure the script has execute permissions and you're running from the correct directory.

## Contributing

Feel free to submit issues and enhancement requests!

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

Copyright (c) 2025 birfincankafein

