class Wavespeed < Formula
  desc "CLI for WaveSpeed AI: generate images, video, audio, and 3D from the terminal"
  homepage "https://wavespeed.ai"
  license "MIT"

  # Standalone executables from the CLI's GitHub Releases: no Node.js needed.
  on_macos do
    on_arm do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.35/wavespeed-darwin-arm64"
      sha256 "53024a1afe149fd3dc11aa66d89f4d21e8ed659a0af6cad60b4d446d1acd130a"
    end
    on_intel do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.35/wavespeed-darwin-x64"
      sha256 "38b52983a43c34e82a4a094954261d2aa9534e7ee705222cfaf29cc67d45d7b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.35/wavespeed-linux-arm64"
      sha256 "8ab3edb6931391794a6b4e8903a6f32c21ec3b18b417075fddaad69da5686eab"
    end
    on_intel do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.35/wavespeed-linux-x64"
      sha256 "ce0da7b9f7460141deac1d5d56557d170722176e7a5401577cd2e88fce3a9a0a"
    end
  end

  def install
    bin.install Dir["wavespeed-*"].first => "wavespeed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wavespeed --version")
  end
end
