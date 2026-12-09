# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1209.4802/bodo-darwin-arm64"
  version "2026.1209.4802"
  sha256 "3ffb5e0b84d26875d76e9f0f9e2eac844f843682894e8fb0b30be66ebc610b36"
  license :cannot_represent

  livecheck do
    url "https://cli.bodo-app.com/stable/manifest.json"
    regex(/^v?(\d+(?:\.\d+)+(?:-rc)?)$/i)
    strategy :json do |json, regex|
      json["version"]&.[](regex, 1)
    end
  end

  on_macos do
    depends_on arch: :arm64 unless Hardware::CPU.in_rosetta2?
  end

  on_linux do
    on_arm do
      url "https://cli.bodo-app.com/v/2026.1209.4802/bodo-linux-arm64"
      sha256 "981498382fa80346ed7551c0c8bfbc1756b914a7838e52ee354e0f4d8ce7b261"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1209.4802/bodo-linux-x64"
      sha256 "b76e1de1254b53fa284a4184f1c6f2f714cbf1efdd687596bdd9a10f7db1ea74"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
