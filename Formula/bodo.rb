# Formula/bodo.rb — erzeugt aus dem Kanal-Manifest, nicht von Hand ändern.
#
# Quelle: scripts/cli-channels.ts (Verb `rendern`). Fassung und jede Prüfsumme stammen aus
# https://cli.bodo-app.com/stable/manifest.json — eine Wahrheitsquelle für alle Kanäle.
class Bodo < Formula
  desc "Kommandozeile der Bodo-Unternehmensplattform"
  homepage "https://cli.bodo-app.com"
  url "https://cli.bodo-app.com/v/2027.101.4874/bodo-darwin-arm64"
  version "2027.101.4874"
  sha256 "880a9b06394e9bebbb8515094152eafe346e319e25e0848fd8733e23c77c50d3"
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
      url "https://cli.bodo-app.com/v/2027.101.4874/bodo-linux-arm64"
      sha256 "1e5d75c70d2bdee3fa366cc4098d550bacb9d647fceb20f71b076407740bc62c"
    end
    on_intel do
      url "https://cli.bodo-app.com/v/2027.101.4874/bodo-linux-x64"
      sha256 "329cc93999bd44bd2b74c79365eaf7f592aec047cdd1ccf1802c40cf65f5d7c3"
    end
  end

  def install
    bin.install Dir["bodo-*"].first => "bodo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bodo version")
  end
end
