# Rendered by .github/workflows/release.yml on every vX.Y.Z tag, then pushed to
# AgiMaulana/homebrew-discoursa as Formula/discoursa.rb. Edit this file, not the tap.
class Discoursa < Formula
  desc "Local-first social media intelligence & comments scraper CLI (Discoursa)"
  homepage "https://github.com/AgiMaulana/discoursa"
  version "1.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_darwin_arm64.tar.gz"
      sha256 "00458c77af404d4a72ded910bcb0c56d91068ec796978e54bf428d35d7765129"
    else
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_darwin_amd64.tar.gz"
      sha256 "ce952b74dd2af5e0de92ac3fb1ffb82e1919df91d655310d331f9238a9910f8a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_linux_arm64.tar.gz"
      sha256 "107cdc2ae1c29a410c54b7f738fe6311ff5898564c2164f454666abed9f6e8cf"
    else
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_linux_amd64.tar.gz"
      sha256 "7a144ffbffc1de47407c4358b1c6f1ee40e5b644347ea0df873ba984da49a63a"
    end
  end

  def install
    bin.install "discoursa"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/discoursa version")
  end
end
