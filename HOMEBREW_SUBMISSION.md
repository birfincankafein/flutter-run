# Homebrew Core Submission Guide

This guide will help you submit `flutter-run` to the official Homebrew core repository.

## Prerequisites

1. Create a GitHub release tag (e.g., `v0.1.0`)
2. Update the formula with the correct version and SHA256

## Steps to Submit

### 1. Create a GitHub Release

```bash
# Create and push a tag
git tag v0.1.0
git push origin v0.1.0

# Create a GitHub release (via GitHub web interface or GitHub CLI)
gh release create v0.1.0 --title "v0.1.0" --notes "Initial release"
```

### 2. Calculate SHA256

After creating the release, calculate the SHA256:

```bash
shasum -a 256 <(curl -sL https://github.com/birfincankafein/flutter-run/archive/refs/tags/v0.1.0.tar.gz)
```

Update the `sha256` field in `Formula/flutter-run.rb` with the output.

### 3. Submit to Homebrew Core

**Note:** Homebrew requires formulae to be in a tap for local testing. Since we're submitting to Homebrew core (not creating a custom tap), you'll test the formula after adding it to the homebrew-core repository.

1. Fork the [homebrew-core](https://github.com/Homebrew/homebrew-core) repository
2. Clone your fork:
   ```bash
   git clone https://github.com/YOUR_USERNAME/homebrew-core.git
   cd homebrew-core
   ```
3. Copy the formula to the correct location:
   ```bash
   cp /path/to/flutter-run/Formula/flutter-run.rb Formula/flutter-run.rb
   ```
4. Create a new branch:
   ```bash
   git checkout -b flutter-run
   ```
5. Test the formula (now that it's in a proper tap structure):
   ```bash
   # Test installation
   brew install --build-from-source Formula/flutter-run.rb
   
   # Test the installed binary
   flutter-run --help
   
   # Run audit checks
   brew audit flutter-run
   brew style flutter-run
   ```
6. Commit and push:
   ```bash
   git add Formula/flutter-run.rb
   git commit -m "Add flutter-run formula"
   git push origin flutter-run
   ```
7. Create a Pull Request on the Homebrew core repository

## Formula Location

The formula file is located at: `Formula/flutter-run.rb`

## Notes

- Homebrew core requires stable releases (tagged versions)
- The formula uses the GitHub archive URL format
- Make sure the `sha256` is correct before submitting
- The formula includes a `head` version for development/testing
- **Important:** You cannot test the formula directly from your repository because Homebrew requires formulae to be in a tap. Test it after copying to the homebrew-core repository structure.

## Testing Checklist

- [ ] Formula installs successfully
- [ ] `flutter-run --help` works
- [ ] Formula passes `brew audit flutter-run`
- [ ] Formula passes `brew style flutter-run`
- [ ] Test block executes successfully


