# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2026.1130.4783/bodo-darwin-arm64"
  version "2026.1130.4783"
  sha256 "1595b72499a807266be5df95249d22be303c861afa40137e19e967b99030df8e"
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
      url "https://cli.bodo-app.com/v/2026.1130.4783/bodo-linux-arm64"
      sha256 "2def16b8d4957e793b3c22d9c9b1dba04037ee0df852471cf560d9cb6c8b4080"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2026.1130.4783/bodo-linux-x64"
      sha256 "73e4c69dd8dee1fa3c18b84a46b13a9e126443671021f193ba9101575a9c464b"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
