# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1201.4785/bodo-darwin-arm64"
  version "2026.1201.4785"
  sha256 "df74d838d4eea3d334d7f5751bb289925ed542f139746795398788220e03263a"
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
      url "https://cli.bodo-app.com/v/2026.1201.4785/bodo-linux-arm64"
      sha256 "ee4911927c7a1e117214a6ea0e06a358e0fd301670915e5263a2d3df9d2b4287"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1201.4785/bodo-linux-x64"
      sha256 "15da894b71f2c1e8efe6c77daf5a23471928ade586c5b8201d37ca874e2df0fb"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
