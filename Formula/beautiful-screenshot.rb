class BeautifulScreenshot < Formula
  desc "Render screenshots locally from the command line or over MCP"
  homepage "https://github.com/alikimovich/homebrew-tap"
  url "https://github.com/alikimovich/homebrew-tap/releases/download/beautiful-screenshot-1.0.0/beautiful-screenshot-1.0.0-macos.zip"
  version "1.0.0"
  sha256 "b3ae655182e4c0ea05ffcb9fffe0732d7b582e3c377e4677755ac49a5d5a5b22"

  bottle do
    root_url "https://github.com/alikimovich/homebrew-tap/releases/download/beautiful-screenshot-1.0.0"
    sha256 cellar: :any_skip_relocation, all: "a5ab6bb47ee6e3493e40ac48e12cc287d6d7ac9ccca9fcfbf26950300c975e5a"
  end

  depends_on macos: :sonoma

  def install
    # Homebrew may strip the sole enclosing bin directory on extraction.
    source = File.directory?("bin") ? Pathname("bin") : Pathname(".")
    libexec.install source/"beautiful-screenshot", source/"ScreenshotKit_ScreenshotPresetAssets.bundle"
    bin.install_symlink libexec/"beautiful-screenshot"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/beautiful-screenshot --version").strip
    presets = JSON.parse(shell_output("#{bin}/beautiful-screenshot list-presets --json"))
    assert presets.fetch("images").any? { |image| image["name"] == "preset1" && image["available"] }
  end
end
