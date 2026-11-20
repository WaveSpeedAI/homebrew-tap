class Wavespeed < Formula
  desc "CLI for WaveSpeed AI: generate images, video, audio, and 3D from the terminal"
  homepage "https://wavespeed.ai"
  license "MIT"

  # Standalone executables from the CLI's GitHub Releases: no Node.js needed.
  on_macos do
    on_arm do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.36/wavespeed-darwin-arm64"
      sha256 "ed5d828f77c1972155e79a4cc19cf2d6c28e4302e9ed5139b4b201d2efd10214"
    end
    on_intel do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.36/wavespeed-darwin-x64"
      sha256 "d3a35296ab146a7cf7a5c12a75dcae88e893ae071176480a3c4c8df26e4c4dcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.36/wavespeed-linux-arm64"
      sha256 "855e6c0401c5cb2461477818419a4027e1d52dea0c2b9b1e1c087e0d298ac54a"
    end
    on_intel do
      url "https://github.com/WaveSpeedAI/wavespeed-cli/releases/download/v0.4.36/wavespeed-linux-x64"
      sha256 "79f5f8b9e645e9ff0b811719a11707ff2c39565f70f8468eb48d345b6498178a"
    end
  end

  def install
    bin.install Dir["wavespeed-*"].first => "wavespeed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wavespeed --version")
  end
end
