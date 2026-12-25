# Rendered by .github/workflows/release.yml on every vX.Y.Z tag, then pushed to
# AgiMaulana/homebrew-discoursa as Formula/discoursa.rb. Edit this file, not the tap.
class Discoursa < Formula
  desc "Local-first social media intelligence & comments scraper CLI (Discoursa)"
  homepage "https://github.com/AgiMaulana/discoursa"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_darwin_arm64.tar.gz"
      sha256 "c33421daabdbe19fe5bdb6ce0465dcc45f136699d54925e3245ed1f4d6c371fa"
    else
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_darwin_amd64.tar.gz"
      sha256 "69b463e1116fe09af00c6f1ac0685389f5bd904ca85faf628281a29083be9246"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_linux_arm64.tar.gz"
      sha256 "60581da16a53da9187714eb41e9aa66998871ac9c29f28af32a3d64b8918d181"
    else
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_linux_amd64.tar.gz"
      sha256 "9b20f19576df061d97e3456ce795e14d6db13101d7ea6cbe68e032ed566013ca"
    end
  end

  def install
    bin.install "discoursa"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/discoursa version")
  end
end
