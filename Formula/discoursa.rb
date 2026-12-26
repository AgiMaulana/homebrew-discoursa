# Rendered by .github/workflows/release.yml on every vX.Y.Z tag, then pushed to
# AgiMaulana/homebrew-discoursa as Formula/discoursa.rb. Edit this file, not the tap.
class Discoursa < Formula
  desc "Local-first social media intelligence & comments scraper CLI (Discoursa)"
  homepage "https://github.com/AgiMaulana/discoursa"
  version "1.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_darwin_arm64.tar.gz"
      sha256 "28359ad58f459965e1feff73301164f2e5a508aa3d67cb5b151f080363b45335"
    else
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_darwin_amd64.tar.gz"
      sha256 "9845bbf912ac9ef8ac6329bd6c914917ebc7ba11e4682fcdd1219523c79e1aca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_linux_arm64.tar.gz"
      sha256 "350b974f6e6c835d9507059fab32122eedb1e23bb872f08d3d99ee2cf9f672f9"
    else
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_linux_amd64.tar.gz"
      sha256 "fc3eaf6e34bc5c53b1bcc692d234cd8951416d94b77159d0916e0e6a95a527cd"
    end
  end

  def install
    bin.install "discoursa"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/discoursa version")
  end
end
