# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1209.4804/bodo-darwin-arm64"
  version "2026.1209.4804"
  sha256 "44c232897240fc4b40512f55d5851b4e124442d2cc0cfa8662b65ba7b940d123"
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
      url "https://cli.bodo-app.com/v/2026.1209.4804/bodo-linux-arm64"
      sha256 "e9b2b23c0b5ac6042c304381f9dc79323c1557a9e2d56d9ab43a601f6b19336a"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1209.4804/bodo-linux-x64"
      sha256 "9c372aeed81164c1ac2008e166a3dad450e7b3928b8134ccbfea939a05f60a30"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
