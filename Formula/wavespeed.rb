class Wavespeed < Formula
  desc "CLI for WaveSpeed AI: generate images, video, audio, and 3D from the terminal"
  homepage "https://wavespeed.ai"
  license "MIT"

  # Standalone executables from the CLI's GitHub Releases: no Node.js needed.
  on_macos do
    on_arm do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.38/wavespeed-darwin-arm64"
      sha256 "94e595d7a7ec0e624574c0d20d1eb31bf28592e5a9b2a7dc962d38ef9d51444b"
    end
    on_intel do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.38/wavespeed-darwin-x64"
      sha256 "bfad773055fc323baacaaafccbeb4bae2a08e9319959d32f66fe91c6bf3382dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.38/wavespeed-linux-arm64"
      sha256 "cac5463b0fd66e0a6b4d21c53856c74e5e70999448514ddfd06f79e8e296cd0d"
    end
    on_intel do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.38/wavespeed-linux-x64"
      sha256 "192e763bb2d293824db044e6dca91c8db22d0462dde375665bad40809346b33e"
    end
  end

  def install
    bin.install Dir["wavespeed-*"].first => "wavespeed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wavespeed --version")
  end
end
