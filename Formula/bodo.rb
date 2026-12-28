# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1228.4851/bodo-darwin-arm64"
  version "2026.1228.4851"
  sha256 "2a6ade79c87d5f21fd1731d54b2618ae567db10d8c0cd926edfa5f92ecf3dcbb"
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
      url "https://cli.bodo-app.com/v/2026.1228.4851/bodo-linux-arm64"
      sha256 "e386e5bf3e9bdf69f588c079434503791e69a8cdf108e55ad34dbdd0cb85bab4"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1228.4851/bodo-linux-x64"
      sha256 "a4e9907b1df859cc9b9460b9df9d0430a80e9479d3f744f02629f207cdd3dbf6"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
