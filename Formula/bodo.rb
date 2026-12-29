# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1229.4856/bodo-darwin-arm64"
  version "2026.1229.4856"
  sha256 "6bfe71f6364e84af54e46e2d61aecf632fb52e02ae7a601d54e551863e4e5454"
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
      url "https://cli.bodo-app.com/v/2026.1229.4856/bodo-linux-arm64"
      sha256 "886e8988eda4346d71eb556eb47dcb914c77ceb11c1027882e69d5b9d629a305"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1229.4856/bodo-linux-x64"
      sha256 "10666318804633ec5ed833d2377721cf683ffaaed689f89ccba58537390fa0ba"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
