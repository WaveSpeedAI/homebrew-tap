class Wavespeed < Formula
  desc "CLI for WaveSpeed AI: generate images, video, audio, and 3D from the terminal"
  homepage "https://wavespeed.ai"
  license "MIT"

  # Standalone executables from the CLI's GitHub Releases: no Node.js needed.
  on_macos do
    on_arm do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.40/wavespeed-darwin-arm64"
      sha256 "5d475e566d8e9bb5e27213548b0d33ede6c12f77940c52876b68aa3be8c57bea"
    end
    on_intel do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.40/wavespeed-darwin-x64"
      sha256 "7ecb7b1ba68919ebb714deb5228e04f04a2b02b9b8622798f42456c9e5dde5f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.40/wavespeed-linux-arm64"
      sha256 "60557643c4c449bfd4f67b35e4bcb611f0e16d7a170dcbcf0fd0e0682a46c644"
    end
    on_intel do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.40/wavespeed-linux-x64"
      sha256 "2f9b50c0823d270739616c1c6a08e26790a9834414e5a66fc47863dc9a50b257"
    end
  end

  def install
    bin.install Dir["wavespeed-*"].first => "wavespeed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wavespeed --version")
  end
end
