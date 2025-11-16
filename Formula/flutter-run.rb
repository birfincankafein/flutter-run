class FlutterRun < Formula
  desc "Run Flutter applications on multiple devices simultaneously"
  homepage "https://github.com/birfincankafein/flutter-run"
  url "https://github.com/birfincankafein/flutter-run/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c0d51188807e46e3b9ea6e6cdafee4969e3600ad537b2b0f2f3787ffb619155c" # Run: shasum -a 256 <(curl -sL https://github.com/birfincankafein/flutter-run/archive/refs/tags/v0.1.0.tar.gz)
  license "MIT"
  head "https://github.com/birfincankafein/flutter-run.git", branch: "main"

  depends_on "python@3"

  def install
    bin.install "flutter-run"
  end

  test do
    # Test that the script exists and is executable
    assert_predicate bin/"flutter-run", :exist?
    assert_match "Run Flutter app on multiple devices", shell_output("#{bin}/flutter-run --help", 1)
  end
end

