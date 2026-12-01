# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1201.4789/bodo-darwin-arm64"
  version "2026.1201.4789"
  sha256 "5663f29393134a6cd54f5a734d0fda74825fb156616254e1079846c2c91eceab"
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
      url "https://cli.bodo-app.com/v/2026.1201.4789/bodo-linux-arm64"
      sha256 "c266659c772108bfcab3986932363b8422f4ad1c6c5bed0cf0a052a7e2ec08c6"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1201.4789/bodo-linux-x64"
      sha256 "51764819a57a8a8b52aa66259aa2ebc48d3736dc28852e241e9b5f9f8df15b84"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
