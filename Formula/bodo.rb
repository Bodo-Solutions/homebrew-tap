# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1214.4814/bodo-darwin-arm64"
  version "2026.1214.4814"
  sha256 "d97f50209135d770cacf1d3d0f34788368223ec1d686584585b592ede1a317dd"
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
      url "https://cli.bodo-app.com/v/2026.1214.4814/bodo-linux-arm64"
      sha256 "e02219e9dce6cd9161e678a7169360367a11134241cc9ee0fe9f58c8eea1c957"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1214.4814/bodo-linux-x64"
      sha256 "3f6ef9ccb0e35c7a51d42873929afad075d97a0b802d8a9f788b77cd9e572def"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
